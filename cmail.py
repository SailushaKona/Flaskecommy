import smtplib
from email.message import EmailMessage
def sendmail(to,body,subject):
    server=smtplib.SMTP_SSL('smtp.gmail.com',465)
    server.login('sailusha.kona7@gmail.com','stvb rkoo nvjl ynvx')
    msg=EmailMessage()
    msg['FROM']='sailusha.kona7@gmail.com'
    msg['TO']=to
    msg['SUBJECT']=subject
    msg.set_content(body)
    server.send_message(msg)
    server.close()
