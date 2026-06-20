# =====================================================
# DENTAL CLINIC AI AUTOMATION - DEMO SCRIPT
# =====================================================
# Based on Axiora Playbook - Demo 1
# =====================================================

## PRE-DEMO CHECKLIST

- [ ] WhatsApp number connected and working
- [ ] n8n workflows activated
- [ ] Google Calendar has sample appointments
- [ ] Supabase has sample data
- [ ] Screen sharing ready
- [ ] Test message sent successfully

---

## DEMO SCRIPT (Google Meet)

### OPENING (60 seconds)

**[Show your face, make eye contact]**

> "Dr. [Name], before I show you anything — quick question.
> 
> Last Thursday evening, how many WhatsApp messages came in to your clinic that weren't answered until Friday morning?
> 
> [PAUSE. Let them answer or guess.]
> 
> Every one of those is an appointment that either went to a competitor or just didn't happen.
> 
> That's not a receptionist problem — they went home at 6. That's a **system problem**. And today I'm going to show you the fix."

---

### DEMO START (Show your screen)

> "I'm going to do something right now. I'm going to send a WhatsApp message to a test clinic number — as if I'm a patient who just found you on Google at 9:47PM on a Saturday."

**[Open WhatsApp on your phone or web]**

**[Type and send this message to your demo number]:**

```
Hi I need appointment for root canal, can I come Saturday morning?
```

> "In a normal clinic — this sits here. Maybe until Monday. The patient probably messages two other clinics and books whoever replies first.
> 
> [PAUSE]
> 
> Watch what happens now."

---

### SHOW N8N EXECUTION (30 seconds)

**[Switch to n8n dashboard]**

> "Look at this. The system already received it. You can see it processing in real time."

**[Point to the execution log — timestamp visible]**

> "The AI has read the message. It understood: root canal, Saturday, morning. No form. No menu. No 'press 1 for booking.' It understood a natural sentence — the same way a human would."

---

### SHOW CALENDAR ENTRY (30 seconds)

**[Switch to Google Calendar]**

> "It's checking your actual Google Calendar right now. It found Saturday 10AM open. It just created the appointment."

**[Show the new calendar entry appearing]**

> "Dr. [Name], that appointment is in your system before you've looked up from wherever you are."

---

### SHOW WHATSAPP REPLY (30 seconds)

**[Show the WhatsApp message received on your phone]**

> "Look at this."

**[Show the confirmation message — professional formatting, maps link]**

> "Ahmed got a reply in 28 seconds. Professional. Branded. With a Google Maps link. At 9:47PM on a Saturday.
> 
> Your clinic was closed. Your receptionist was home. But you just booked a patient."

**[PAUSE. 3 full seconds of silence.]**

---

### SHOW REMINDER + FOLLOW-UP (30 seconds)

> "Friday morning — before his appointment — he gets this reminder automatically."

**[Show reminder message]**

> "Monday, 48 hours after his root canal — he gets a follow-up asking how he's feeling, and an invitation to book his next visit. If he responds positively, the system asks him for a Google review.
> 
> One new patient. Zero staff involvement. From 9:47PM Saturday to a confirmed, reminded, followed-up appointment."

---

### THE CLOSE (60 seconds)

**[Show the ROI numbers on screen]**

> "You told me you get around 50 WhatsApp messages a day. About 15 of those go unanswered. Each one is roughly OMR 75 in lost revenue.
> 
> That's OMR 16,000 a month just in missed leads — not counting no-shows.
> 
> This system costs OMR 449 a month to run. You recover OMR 22,000.
> 
> [PAUSE]
> 
> The only question I have for you is: how many more months do you want to keep that OMR 22,000 on the table?"

---

## TEST MESSAGES FOR DEMO

### Message 1: Standard New Patient
```
Hi, my name is Ahmed. I need to book appointment for root canal. Can I come this Saturday morning?
```

### Message 2: Emergency
```
Hello is anyone there? My child is having tooth pain since evening. Is there any appointment available tomorrow?
```

### Message 3: Returning Patient
```
This is Fatima, I came for cleaning last month. I need whitening appointment, what slots do you have this week?
```

---

## OBJECTION HANDLING

### "It's too expensive"

> "I understand. So let's do the math together. Right now you're losing approximately OMR 22,000 a month in missed leads and no-shows. This system costs OMR 449/month. You'd need to recover less than 3 additional bookings per month to break even. You're currently missing 15 leads a day. If this recovers just 2% of those, you're profitable from week one. The question isn't whether you can afford it — it's whether you can afford not to."

### "We already have a receptionist"

> "That's exactly why this works well. Your receptionist is a professional — they should be focused on patient experience at the desk, billing, handling complex queries, managing in-person relationships. Right now 60% of their time goes to WhatsApp reply typing, calendar checking, and reminder sending. This handles all of that. They become more valuable, not replaced. You're upgrading their role, not eliminating it."

### "We don't need AI"

> "The personal touch happens when the patient is sitting in your chair. What they experience before that is: either a fast, professional response — or silence. A patient who waited 4 hours for a reply doesn't feel a personal touch. They feel ignored. The AI creates the first impression of responsiveness. Your staff creates the actual relationship. Both matter — this just ensures the first impression is never missed."

### "Is patient data secure?"

> "Important question. Here's the data architecture: patient data lives in your Supabase database — your account, your control. We don't store it on our servers. WhatsApp messages flow through Evolution API. We sign a Data Processing Agreement before any work begins, and we can document the full data flow for your compliance review."

### "What if it makes a mistake?"

> "We build the rule sets together before going live. Anything outside normal parameters — an unknown treatment type, an urgent message, a patient with a special note — gets flagged for human review instead of acting automatically. The first two weeks, the system runs alongside your current process so you can verify everything is working exactly as expected before fully switching over. You have full visibility and override control at all times."

---

## POST-DEMO

### Follow-up Email Template

Subject: Dental Clinic AI Automation — Next Steps

Dear Dr. [Name],

Thank you for your time today. As discussed, here's what the AI automation system can do for your clinic:

**Key Benefits:**
- 24/7 WhatsApp response (no more missed messages)
- Automated appointment booking
- 24-hour reminders (reduce no-shows by 35%)
- 48-hour follow-ups (increase repeat bookings)
- Google review requests (boost online reputation)

**ROI:**
- Current monthly loss: OMR 16,000-22,000
- System cost: OMR 449/month
- Net gain: OMR 22,000+/month

**Next Steps:**
1. Schedule a 30-minute discovery call
2. We'll configure the system for your specific needs
3. 2-week trial period
4. Full deployment

Looking forward to working with you.

Best regards,
[Your Name]
