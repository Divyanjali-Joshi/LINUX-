touch Book.txt
add(){
echo "enter book name"
     read name
     echo "enter author name"
     read author
     echo "no of pages"
     read page
     echo "enter price"
     read price
     if [ -z "$name" ] || [ -z "$author" ] || [ -z "$page" ] || [ -z "$price" ]
   then
        echo "entered empty string"
        fi 
   if grep -i "^${name}|${author}|" Book.txt >/dev/null
then
    echo "book already exists"
else
    echo "$name|$author|$page|$price" >> Book.txt
fi 
}
display()
{
echo "enter book name"
      read name
     result=$( grep -i "^$name|" Book.txt)
     if [ -z "$result" ]
     then
                echo " Book not found!"
            else
                echo "$result"
            fi
}
search()
{
echo "enter Author name"
      read author
      count=$(grep -i "|$author|" Book.txt | wc -l)
      result=$(grep -i "|$author|" Book.txt)
      if [ "$count" -eq 0 ]
      then 
      echo "no record for this author"
      else
      echo "no of books of the particular author are:$count"
      echo "$result"
      fi
 }
 while true
do
echo "WELCOME TO THE SCHOOL LIBRARY"
echo "WE HAVE THE FOLLOWING FUNCTIONS"
echo "1.Add book information"
echo "2.Display book information"
echo "3.To list the books of a particular author"
echo "4.To list the count of books in a library"
echo "5.exit"
echo "enter your choice"
read ch
case $ch in
      1)
       add
       ;;
      2)
        display
        ;;
        
     3) search
      ;;
     4)
       echo "no of books in the Library are:$(wc -l <"Book.txt")"
       ;;
     5) echo  "thank you for using"
       exit 0
       ;;
    *) echo "invalid choice"
       ;;
esac

done
 
 
 

  
            
            
