// src/mediasoup/producer-consumer/producer-consumer.service.ts

import { Injectable } from '@nestjs/common';
import { RoomService } from '../room/room.service';
// 인터페이스 임포트: producer-consumer.interface.ts에서 정의된 모든 인터페이스 임포트
import { IConsumeParams, IProduceParams, IProduceDataParams, IConsumeDataParams } from './producer-consumer.interface';
import { Consumer, Producer, DataProducer, DataConsumer, RtpParameters, MediaKind } from 'mediasoup/node/lib/types';
// IClientConsumerData와 ITransport를 src/mediasoup/interface/media-resources.interfaces.ts에서 임포트
import { IClientConsumerData, ITransport } from '../interface/media-resources.interfaces';


@Injectable()
export class ProducerConsumerService {
  constructor(private readonly roomService: RoomService) {}
public async createProducer(params: IProduceParams): Promise<string> {
    const { roomId, peerId, kind, rtpParameters, transportId, appData } = params;
    const room = this.roomService.getRoom(roomId);
    if (!room) {
        throw new Error(`Room ${roomId} not found`);
    }

    const peer = room.peers.get(peerId);
    if (!peer) {
        throw new Error(`Peer ${peerId} not found`);
    }
    
    const transportData = peer.transports.get(transportId);
    if (!transportData) {
        throw new Error('Transport not found');
    }
    if (transportData.type !== 'send') {
        throw new Error(`Transport ${transportId} is not a send transport.`);
    }

    // 🆕 클라이언트에서 보낸 appData와 Peer의 userInfo 병합
    const finalAppData = {
        ...(peer.userInfo || {}),  // Peer의 userInfo
        ...(appData || {}),        // 클라이언트가 보낸 appData (우선순위 높음)
    };

    const producer = await transportData.transport.produce({
        kind,
        rtpParameters,
        appData: finalAppData,  // 🆕 병합된 appData 사용
    });

    peer.producers.set(producer.id, { producer });

    // console.log(`✅ Producer ${producer.id} created for peer ${peerId} (${kind}) with appData:`, finalAppData);

    return producer.id;
}


  public async createConsumer(params: IConsumeParams): Promise<{ consumerData: IClientConsumerData }> {
    const { roomId, peerId, producerId, rtpCapabilities, transportId } = params;
    const room = this.roomService.getRoom(roomId);

    if (!room) {
      console.error(`[ERROR_PRODUCER_CONSUMER_SERVICE] Room '${roomId}' not found when trying to create consumer.`);
      throw new Error(`Room ${roomId} not found`);
    }

    if (!room.router || !room.router.router) {
        console.error(`[ERROR_PRODUCER_CONSUMER_SERVICE] Router not ready for room '${roomId}'.`);
        throw new Error(`Router not ready for room ${roomId}`);
    }

    if (!room.router.router.canConsume({ producerId, rtpCapabilities })) {
      console.error(`[ERROR_PRODUCER_CONSUMER_SERVICE] Router cannot consume producer ${producerId} with given RTP capabilities in room ${roomId}. This often means the producer does not exist or RTP capabilities do not match.`);
      throw new Error(`Router cannot consume producer ${producerId} with given RTP capabilities in room ${roomId}`);
    }

    const peer = room.peers.get(peerId);
    if (!peer) {
        console.error(`[ERROR_PRODUCER_CONSUMER_SERVICE] Peer '${peerId}' not found in room '${roomId}' when trying to create consumer.`);
        throw new Error(`Peer ${peerId} not found in room ${roomId} when trying to create consumer`);
    }

    const transportData = peer.transports.get(transportId);
    if (!transportData || transportData.type !== 'recv') {
      console.error(`[ERROR_PRODUCER_CONSUMER_SERVICE] Receive Transport '${transportId}' not found or is not a receive transport for peer '${peerId}' in room '${roomId}'.`);
      throw new Error(`Receive Transport ${transportId} not found or is not a receive transport for peer ${peerId} in room ${roomId}`);
    }


    // 🔥 [1. 추가] 원본 Producer를 찾아서 appData 꺼내오기
    // (room.peers를 순회하며 해당 producerId를 가진 녀석을 찾습니다)
    let originalProducerAppData = {};
    let producerFound = false;

    for (const otherPeer of room.peers.values()) {
        const producerWrapper = otherPeer.producers.get(producerId);
        if (producerWrapper) {
            // 우리가 이전에 RoomService.produce에서 저장해둔 원본 appData입니다.
            originalProducerAppData = producerWrapper.producer.appData;
            producerFound = true;
            break;
        }
    }

    if (!producerFound) {
        console.warn(`[WARN] Producer ${producerId} not found in room peers. AppData might be empty.`);
    }



    let consumer: Consumer;
    try {
        consumer = await transportData.transport.consume({
            producerId,
            rtpCapabilities,
            paused: false,
            appData: originalProducerAppData,
        });
        console.log(`[DEBUG_PRODUCER_CONSUMER_SERVICE] Mediasoup consumer created: ${consumer ? consumer.id : 'undefined'}`);

        if (!consumer || !consumer.id) {
            console.error(`[ERROR_PRODUCER_CONSUMER_SERVICE] Mediasoup transport.consume returned invalid consumer object for producer ${producerId}.`);
            throw new Error(`Mediasoup transport.consume returned undefined or null for producer ${producerId}`);
        }
    } catch (e) {
        console.error(`[ERROR_PRODUCER_CONSUMER_SERVICE] Caught exception when creating consumer for producer ${producerId}: ${e.message}`);
        throw new Error(`Failed to create consumer for producer ${producerId}: ${e.message}`);
    }

    const clientConsumerData: IClientConsumerData = {
      id: consumer.id,
      producerId: consumer.producerId,
      kind: consumer.kind,
      rtpParameters: consumer.rtpParameters,
      appData: consumer.appData,
    };

    peer.consumers.set(consumer.id, { consumer });

    return { consumerData: clientConsumerData };
  }

  // === DataProducer 생성 함수 시작 ===
  public async createDataProducer(params: IProduceDataParams): Promise<string> {
    const { roomId, peerId, transportId, sctpStreamParameters, label, protocol, appData } = params;
    const room = this.roomService.getRoom(roomId);
    if (!room) throw new Error(`Room ${roomId} not found`);
    const peer = room.peers.get(peerId);
    if (!peer) throw new Error(`Peer ${peerId} not found`);
    const transportData = peer.transports.get(transportId);
    if (!transportData || transportData.type !== 'send') throw new Error(`Send Transport ${transportId} not found or is not a send transport.`);

    const dataProducer = await transportData.transport.produceData({
      sctpStreamParameters,
      label,
      protocol,
      appData,
    });

    if (!peer.dataProducers) peer.dataProducers = new Map();
    peer.dataProducers.set(dataProducer.id, { dataProducer });
    return dataProducer.id;
  }


  
  // === DataProducer 생성 함수 끝 ===

  // === DataConsumer 생성 함수 시작 ===
  public async createDataConsumer(params: IConsumeDataParams): Promise<{ dataConsumerData: any }> {
    const { roomId, peerId, transportId, dataProducerId } = params;
    const room = this.roomService.getRoom(roomId);
    if (!room) throw new Error(`Room ${roomId} not found`);
    const consumerPeer = room.peers.get(peerId);
    if (!consumerPeer) throw new Error(`Consumer peer ${peerId} not found`);
    const recvTransportData = consumerPeer.transports.get(transportId);
    if (!recvTransportData || recvTransportData.type !== 'recv') throw new Error(`Receive Transport ${transportId} not found or is not a receive transport.`);

    // DataProducer를 가진 피어 찾기 (producerPeer의 dataProducers 맵에서 찾음)
    let producerDataProducer: DataProducer | undefined;
    for (const p of room.peers.values()) {
        if (p.dataProducers && p.dataProducers.has(dataProducerId)) {
            producerDataProducer = p.dataProducers.get(dataProducerId)?.dataProducer;
            break;
        }
    }
    if (!producerDataProducer) throw new Error(`DataProducer ${dataProducerId} not found.`);

    // === 오류 해결: label, protocol, appData 속성 제거 ===
    // DataConsumerOptions에는 이 속성들이 직접적으로 포함되지 않습니다.
    const dataConsumer = await recvTransportData.transport.consumeData({
        dataProducerId: producerDataProducer.id,
        // sctpStreamParameters: producerDataProducer.sctpStreamParameters, // 이미 제거됨
        // label: producerDataProducer.label, // 이 라인 제거
        // protocol: producerDataProducer.protocol, // 이 라인 제거
        // appData: producerDataProducer.appData, // 이 라인 제거
    });

    if (!consumerPeer.dataConsumers) consumerPeer.dataConsumers = new Map();
    consumerPeer.dataConsumers.set(dataConsumer.id, { dataConsumer });

    const dataConsumerData = {
        id: dataConsumer.id,
        dataProducerId: dataConsumer.dataProducerId,
        sctpStreamParameters: dataConsumer.sctpStreamParameters,
        label: dataConsumer.label,
        protocol: dataConsumer.protocol,
        appData: dataConsumer.appData,
    };

    return { dataConsumerData };
  }
  // === DataConsumer 생성 함수 끝 ===
}