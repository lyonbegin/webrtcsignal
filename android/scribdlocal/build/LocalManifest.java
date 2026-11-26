import java.nio.file.*;
import pxb.android.axml.*;
public final class LocalManifest {
  static final String NS="http://schemas.android.com/apk/res/android";
  static void attribute(NodeVisitor v,String name,int id,int type,Object value){v.attr(NS,name,id,type,value);}
  public static void main(String[] args)throws Exception{
    AxmlWriter writer=new AxmlWriter();final int[] applications={0},sdkAttributes={0};
    final int minSdk=args.length>2?Integer.parseInt(args[2]):32;
    new AxmlReader(Files.readAllBytes(Paths.get(args[0]))).accept(new AxmlVisitor(writer){
      public NodeVisitor child(String ns,String name){
        NodeVisitor root=super.child(ns,name);if(!"manifest".equals(name))return root;
        return new NodeVisitor(root){
          public NodeVisitor child(String ns,String name){
            NodeVisitor node=super.child(ns,name);
            if("uses-sdk".equals(name))return new NodeVisitor(node){
              public void attr(String ns,String name,int resourceId,int type,Object value){
                if(NS.equals(ns)&&"minSdkVersion".equals(name)){
                  sdkAttributes[0]++;super.attr(ns,name,resourceId,16,minSdk);
                }else super.attr(ns,name,resourceId,type,value);
              }
            };
            if(!"application".equals(name))return node;
            applications[0]++;
            return new NodeVisitor(node){
              public void end(){
                NodeVisitor a=super.child(null,"activity");
                LocalManifest.attribute(a,"name",android.R.attr.name,3,"com.hitel.scribdlocal.LocalPdfActivity");
                LocalManifest.attribute(a,"exported",android.R.attr.exported,18,0);
                LocalManifest.attribute(a,"theme",android.R.attr.theme,1,android.R.style.Theme_Material_Light_NoActionBar);
                LocalManifest.attribute(a,"label",android.R.attr.label,3,"Scribd 로컬 PDF");
                a.end();super.end();
              }
            };
          }
        };
      }
    });
    if(applications[0]!=1)throw new IllegalStateException("application count");
    if(sdkAttributes[0]!=1)throw new IllegalStateException("minSdkVersion count");
    Files.write(Paths.get(args[1]),writer.toByteArray());
  }
}
