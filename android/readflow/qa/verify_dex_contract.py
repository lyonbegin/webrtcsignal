from pathlib import Path
import re
roots=[Path('work/decoded/smali'),Path('work/reflection/smali2'),Path('work/reflection/smali3')]
contracts={
 'okhttp3/OkHttpClient':['newBuilder()Lokhttp3/OkHttpClient$Builder;','newCall(Lokhttp3/Request;)Lokhttp3/Call;'],
 'okhttp3/OkHttpClient$Builder':['<init>()V','build()Lokhttp3/OkHttpClient;','callTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;','connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;','readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;'],
 'okhttp3/Request$Builder':['<init>()V','url(Ljava/lang/String;)Lokhttp3/Request$Builder;','post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;','build()Lokhttp3/Request;'],
 'okhttp3/RequestBody':['create(Lokhttp3/MediaType;Ljava/lang/String;)Lokhttp3/RequestBody;'],
 'okhttp3/MediaType':['parse(Ljava/lang/String;)Lokhttp3/MediaType;'],
 'okhttp3/Call':['execute()Lokhttp3/Response;'],
 'okhttp3/Response':['code()I','body()Lokhttp3/ResponseBody;','close()V'],
 'okhttp3/ResponseBody':['byteStream()Ljava/io/InputStream;','contentLength()J'],
 'com/google/gson/Gson':['<init>()V','toJson(Ljava/lang/Object;)Ljava/lang/String;'],
 'v3/n':['<init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V'],
}
count=0
for cls, methods in contracts.items():
 files=[r/(cls+'.smali') for r in roots if (r/(cls+'.smali')).exists()]
 assert len(files)==1,(cls,'class count',len(files))
 s=files[0].read_text(); declarations=re.findall(r'^\.method public [^\n]+',s,re.M)
 for signature in methods:
  if not any(x.endswith(' '+signature) for x in declarations):
   print('AVAILABLE_METHODS',cls,*declarations,sep='\n')
   raise AssertionError('Missing public reflection method '+cls+'.'+signature)
  count+=1
print('PASS original APK reflection contracts:',count,'public methods')
