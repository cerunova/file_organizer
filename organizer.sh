#!/bin/bash
mkdir -p 文档 图片 压缩包 其他

for file in *
do
    # 跳过目录和脚本本身
    if [ -d "$file" ] || [ "$file" = "move.sh" ]
    then
        continue
    fi
    
    # 判断图片文件
    if [[ "$file" == *.jpg ]] || [[ "$file" == *.png ]] || [[ "$file" == *.gif ]]
    then
        echo "$file 是图片，正在移至图片"
        mv "$file" 图片/
    
    # 判断文档文件
    elif [[ "$file" == *.txt ]] || [[ "$file" == *.docx ]] || [[ "$file" == *.pdf ]]
    then 
        echo "$file 是文档，正在移至文档"
        mv "$file" 文档/
    
    # 判断压缩包
    elif [[ "$file" == *.zip ]] || [[ "$file" == *.tar.gz ]]
    then 
        echo "$file 是压缩包，正在移至压缩包"
        mv "$file" 压缩包/
    
    # 其他文件
    else
        echo "$file 是其他，正在移至其他"
        mv "$file" 其他/
    fi
done

echo "分类完成！"
