Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796653926;
	b=GXEuJ8o0QRxfJQNCgWBP+9b2tZMTD2whceQmHLcE22myEvV58V+obRPv9xLUigBATLjz
	 VEo7mb3YjnE7Qr4iG6/BzIuoc7v+8W9KFjQ1qchBVAW8ZBzYIxcRd2yjdOvOXb4iDpwEU
	 6CGAKl9ZjkkCocX3+cia+JH0Y5bNhGslI27Qnq0TOu35dNIs01W382jxin1W720eNZe6e
	 b1X9AJxNX9rdzpmzl4/443goejkm/UlylwhBFCjoZrJafCFo46ZA7nXtcrWReyYP1IUWM
	 uveSyzblZdg03bcojny/J6O8E8Yqfgykv0vIsvvFro42IjgBz45uBqeutA3YpDT3pyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Df0J8Fe6QMQeeA8ktmeO0G1EZZwO6c1QsOYo2EIxUjo=;
	b=Nl9EQkgyaTf1eFC2Udqzxn7aG30WGWUFpY13EkPMIWPq1hmwKRgdOIpBsiikW47AXayc
	 FcD5I4q0KwYaGSeJnlsOlmYXFTLWHHRs0QaEqnqEkoz18mWWQOQ+Pe6sdCDvolF7hfy/M
	 EmJAE+mAEtibeNQFLGCtAqzMILW8FYB6hH6JpHdOUjso02eX/9fc0pCP6qSHCHJnde9gS
	 mb1DVdki91UyQ1fxyWlnqPA+z91BT2xrJdadjRBdk7QPl8WVzOQ4CbDiYrh66Pz1xbJna
	 WM91s+5Ycfm1j3sceVwWUXb+DsXtukN1vwGwFS1IkaA2wZJ5xwqd7crxobLPf89iVxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A4MeYgAx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C527606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 14:32:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C527606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A4MeYgAx
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6bb20f5e97aso362060a12.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 06:32:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796653924; cv=none;
        d=google.com; s=arc-20260327;
        b=HJ/sh8P5UBVk9sqHV0/Z97s+qhltRjDlaJIocqR8lVZvkWVgWo0yCbc+WO6y9z02zT
         O1Yd5ya/y9MCcy0LGA6TFuuyvjuyi7vXR/kqSg9UF6zp2bAeX/57Ij1RuE4RXJGLa9FQ
         as8d+6hd4FRqxvT/m/eY4uZCZEpTDifBCkH3B9PRgp9qAwUn/gvDZGE3OYaq8Tf9xvHN
         MVCZCqvGBBw1Lo4Rt9E3Sz8+6WdLZSr3xcuyuWkNcUIt+rgVLYKhQk3O1ajHS6uzYNTq
         x/ZL7fdgc4M2yHbkY2P9mh2HtVpMb6OfJIGT2URNpeIpMWLLCNtA8El9TphoMHUriBa3
         fEtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Df0J8Fe6QMQeeA8ktmeO0G1EZZwO6c1QsOYo2EIxUjo=;
        fh=v4Z3N2Htbr8NtGqMLkQjkIE/EbeUcf6lhEWEAm07n3g=;
        b=KC6Mk9tNI65IlqU0TjhgPUS81Rohqy5jxPnkyXMpc6pTAfH8p+/4blKegfsw6Fgp1J
         1WcW5s977lswUK9l6g8LN8stk+sP0It6rbwR2a8KUqvZXzjzX+3XfW2n+TBmmWQAYVVs
         WCbGKh+ZUSZvclhCXAvQP1CjefCozIRibx8/unxi2Bj3W6M7B2tf+P6G8NFemzXz6zL1
         ORJMc0HGP4ut+KLg2blokFt9Q0rsEUoGZndgaoYpQL/zRPNphck+SbNDDMVhEZxddGgT
         hLvmTzshcRwnrOMqbjCfSsMhiQlLpmF55W2FMeXvVtAdVzfwEmzhA5PYh33IbpvXs6O7
         VHWA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796653924; x=1797258724; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Df0J8Fe6QMQeeA8ktmeO0G1EZZwO6c1QsOYo2EIxUjo=;
        b=A4MeYgAxBOieQIr6FNHQO7IjiNmaNEZiY066zIJwgPe8BBu5N7n3pKmXoT0t2HbXul
         7JqHfpyhTthKNXZpJzEoLLck5Suc0muFh8y6ElDzfIK8lxe0rqJYaszleEHzFKxHgjPH
         WxrALBJSQqnR8VbcjrC0caSN4XYS61LLOjx8Dkads9mmXhXIyTpa4MJX3z5VLrDWJRud
         tJRgNvdzmlfOWW0xyjv7dueWrG/gS58BDT3PGV1c6uz9DxMOZMeBldZ5+J88d5TXDbPC
         nHMWaIIkBw78SWp4doad+QlM5eje7O6gRunRxB6M56360oOctWp2h8AfiOggEWXbBlOb
         zBag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653924; x=1797258724;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Df0J8Fe6QMQeeA8ktmeO0G1EZZwO6c1QsOYo2EIxUjo=;
        b=KW5Km3/LAMtgmAInVfaaWckVBS1+Ro9806H22lK00Ep/g9i/uE26FtnRgNPp9ajyay
         KGRHkTWj6HXDz+Tshs/FzECqWb8qCAHpxITqX85IIzqo7LcuufU1uHkpXTrGMWHfgy65
         9TBOxLFfCE+/aYjo4Vl7tWgCXMm4ZDwhEB59iWlay/2pWcoY6xH7iY8bpHZB5p4MBpPO
         SSAwHQFwbkLHPCt2+kIopm/3J2O6tdYlvXuoT+nMYwUdXULKgEymsTrOvpxGtd3oQwJD
         ovWrhGR9bEnyZtoiXss1qfmNTe0IvmM78tUQUClULIfyVyB8XlQTNjVu3kNN3TgJX18D
         jSDg==
X-Gm-Message-State: AB4q+uGGILXQiXbx7mK/DFsuSAbJ9zedFnBeOboLWgthlrZSt3zINF33
	gWR8HLJVPhqgBpqOBlGpdkXscJJLIxU57o1mBffebiQlJBcOAUWttuuKjEhEPHXOT+jSUdEWGGr
	2Xez1fKC+XNwpv4zWDksii2mgrKxr+uc=
X-Gm-Gg: AZFdTZelUGj5b7KDTBWhseWwoZJ+HpQ43VSHtpj0kS/kyy/lxKDSk63oRG4XKsjA6CZ
	nNfI0ZmkXO/0m9biawrdTu/0/RNHyhgHXFK5a67dgJ0AO1/x8Qrdxt9iwksnL9ZtjngNJiWOl7C
	vqsjnR+9Wit8QHb673XKA3hJVqUs6qcXKEoWftsZyHENbLssQwmnXs+iDDhAaprYvR7w4kexwiw
	sJGV+/ULuRl1ItaxL7DaJSFxSLxLGCmp/T4L478OC6DWtSQ1vfPMz7nqw8o985n7hw+0PoOJ7CO
	d3YzVvdYWOg8/ix3YzYF1HvNvHNpn6UZbxa4d9lTS6S4R4oJHKggcy2TeOZwhf9ebVKy34yfz9F
	0taMpbi4xBe5/QVvckammVB3im0zhFRYL+TMs9m5AyaWoab8ld0IvG4T7KxZySw2xf9ul5TQ=
X-Received: by 2002:a05:6402:234b:b0:6b4:28d7:7b63 with SMTP id
 4fb4d7f45d1cf-6bcd8d0fe2cmr5715665a12.0.1796653924115; Mon, 07 Dec 2026
 06:32:04 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203221405.682222-1-rolandschober1968@gmail.com> <CABBYNZ+fQuVq+j5=WLF5ei+KTK8EVZPkpozMuf01xODt+dD6Lg@mail.gmail.com>
In-Reply-To: <CABBYNZ+fQuVq+j5=WLF5ei+KTK8EVZPkpozMuf01xODt+dD6Lg@mail.gmail.com>
From: Roland Schober <rolandschober1968@gmail.com>
Date: Mon, 7 Dec 2026 15:31:52 +0100
X-Gm-Features: Aa3M54q6hF9Ng5HpyhadlzfP7L0tLApwPHwih7fLr-dcJzHp8qzyrqDcip9xEKU
Message-ID: <CAC3RtN-FCZ+LWm+XWMotjppewc94yZ0TCOo6LdgJwhbcjuvATg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/6] Bluetooth: Periodic advertising and PAwR over MGMT
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Luiz,

thanks for the answers. v3 follows, here is what I found for the open
points.

> > 2. Set Periodic Advertising Subevent Data is sent with hci_send_cmd()
> >    and answered from the Command Complete handler, [...] Queued with
> >    hci_cmd_sync_queue() it waited behind the connection setup, and
> >    the controller refused the data as too late [...]
>
> Weird, it should take that long for the kernel to schedule the
> callback. Maybe something else is holding the queue? Does it happen
> with the emulator as well or only on a real controller? We need the
> command complete/status in order to send commands but perhaps there is
> an entry waiting for a custom event to continue.

That is it: scheduling takes 1 to 2 ms, the rest is an entry which
waits for an event. I measured it with the command queued (v3 does
that), from the btmon timestamps of the data request event and of the
command which answers it; btmgmt answers every request at once.

With nothing else going on (min / median / max):

  emulator                       1.2 / 1.9 / 2.4 ms   (19 answers)
  Nordic controller, BabbleSim   0.6 / 1.3 / 5.6 ms   (96 answers)

With one LE connection set up, updated and closed while the train runs
(Nordic controller), 82 of 89 answers were as fast as above and 7
waited 43 to 298 ms. The queue was held by:

  LE Extended Create Connection, until the connection is there   46 ms
  LE Read Remote Features, until its event                      244 ms
  LE Connection Update, until its event                         347 ms
  Disconnect, until Disconnect Complete                          51 ms

The controller refused 4 of the 7 as late (3 Command Disallowed, 1 Too
Late). The train has 5 subevents, 60 ms apart, so an answer which
waits 100 ms has missed its first subevents.

On the emulator I took an entry which never gets its event: a broadcast
sink (isotest -r) for a broadcaster which is not there.
hci_le_pa_create_sync() held the queue for 35 s, until its timeout.
Ending isotest after 6 s did not end the wait. No answer went out in
that time, and neither did a Remove Advertising.

So hci_send_cmd() in v2 avoided the wait, but it was wrong, as Sashiko
found: the Command Complete of a command sent past the queue ends the
wait of the entry which waits for an event (hci_req_cmd_complete()
takes it for the end of that request). v3 queues the command. The
price is that answers are late while a connection is set up, updated
or closed. The application gets the error, and the controller asks
again for the next periodic advertising event. I think that is good
enough to start with, but if you see a way to send a command while an
entry waits for an event, I would take it.

> > 3. The kernel does not check that the subevents of the answer are the
> >    requested ones, [...]
>
> It maybe worth doing some basic checks just to avoid wasting HCI
> command/event exchanges when it is clear that the parameters are
> invalid.

v3 checks before anything is sent: 1 to 15 entries, every subevent is
one of the train and named once, the response slots are within those
of the train, and the entries fill the command exactly. Add Periodic
Advertising Parameters refuses PAwR values which cannot be right:
subevents which do not fit into the interval, response slots which do
not fit into a subevent. Whether a subevent was requested is still
left to the controller: the kernel would have to track the requests
for that.

> > 5. The two events go to all MGMT sockets. Should they go only to the
> >    socket which added the instance?
>
> I guess we should follow what was done with extended advertising
> commands here, [...]

Advertising Added and Advertising Removed go to all sockets but the
one which sent the command, and no socket owns an instance. So the two
events stay as they are, to all sockets.

> > 6. New in v2: an instance with a timeout which is periodic is removed
> >    as a whole when the timeout ends, train included (patch 3). [...]
>
> Yes, but only if the instance was created solely for periodic
> advertising. If it was first created separately (using the extend adv
> command) and then periodic advertising was programmed on top of it
> then it should probably remain.

Over MGMT every periodic instance is created with Add Extended
Advertising Parameters first, none is created solely for periodic
advertising. So v3 keeps the instance and its train when the
advertising of the set ends: no Advertising Removed, the data requests
go on, Add Extended Advertising Data starts the advertising again and
Remove Advertising ends the train. An instance without periodic
advertising is removed as before. This also takes the queued removal
of v2 out, and with it the races Sashiko found there.

> Sashiko still has many issues:
> [...]
> It is probably more efficient if you watch its comments and quickly
> iterate over them until it is all green.

Thanks for the pointer, I had not seen its review. I went through all
23 findings; the cover letter of v3 says what was done for each. The
larger changes:

 - The train is enabled by Add Extended Advertising Data, after the
   set, and no longer by Add Periodic Advertising Parameters. A step
   which fails later can then not leave a train behind in the
   controller.
 - The handlers only check and queue. The queued function takes the
   values from the command, checks the instance again under hdev->lock
   and puts the old values back if the controller refuses.
 - Add Periodic Advertising Parameters is refused with Busy while the
   instance advertises or its train runs. Add Advertising and Add
   Extended Advertising Parameters are refused with Busy for a
   periodic instance: it has to be removed first.
 - A periodic instance gets an advertising SID no other instance has.
 - Set Periodic Advertising Subevent Data is queued and has a pending
   command with a completion callback, which also closes the "known
   gap" of v2.

From now on I run Sashiko here before I send a version.

Regards,
Roland


Am Fr., 4. Dez. 2026 um 15:50 Uhr schrieb Luiz Augusto von Dentz
<luiz.dentz@gmail.com>:
>
> Hi Roland,
>
> On Thu, Dec 3, 2026 at 5:14=E2=80=AFPM Roland Schober
> <rolandschober1968@gmail.com> wrote:
> >
> > Hi Luiz,
> >
> > v2 of the RFC for periodic advertising and the advertiser side of
> > Periodic Advertising with Responses (PAwR) over MGMT. The interface
> > is the one of v1, and the questions on it are still open; v2 fixes
> > one more case in the kernel, which the review of the BlueZ series
> > brought up, and is rebased onto bluetooth-next.
> >
> > Changes in v2:
> >  - New patch 3: an instance with a timeout and periodic advertising.
> >    When the timeout ends the controller stops the advertising of the
> >    set, and the kernel freed its instance. The periodic advertising
> >    went on in the controller, and nothing stopped it any more. The
> >    kernel now disables it and removes the set.
> >  - Patch 2 is the fix I sent on its own after v1 ("Bluetooth:
> >    hci_sync: Disable PA before removing an advertising set"), with
> >    that commit message. The code is the one of v1.
> >  - Rebased onto bluetooth-next. Patches 1 and 4 to 6 are unchanged.
> >
> > v1: "[RFC PATCH 0/5] Bluetooth: Periodic advertising and PAwR over
> > MGMT"
> >
> > The interface (patches 4 to 6):
> >
> >   Add Periodic Advertising Parameters (0x005d)
> >       Makes an instance created with Add Extended Advertising Parameter=
s
> >       periodic, before Add Extended Advertising Data enables it. With a
> >       number of subevents it is PAwR, without it is plain periodic
> >       advertising.
> >   Add Periodic Advertising Data (0x005e)
> >       The data of a plain periodic advertising train.
> >   Periodic Advertising Subevent Data Request event (0x0035)
> >       The controller asks for the data of a range of subevents.
> >   Set Periodic Advertising Subevent Data (0x005f)
> >       The answer: the data of one or more subevents, in one HCI command=
.
> >   Periodic Advertising Response Report event (0x0036)
> >       The responses received in the response slots of a subevent.
> >
> > The parameters and the entries are those of the HCI commands and
> > events, in their units; the advertising handle is replaced by the
> > instance.
> >
> > Questions:
> >
> > 1. New commands, or flags and parameters added to Add Extended
> >    Advertising Parameters and Add Extended Advertising Data? I chose
> >    commands of their own because the existing ones have no room for
> >    the parameters, and an instance can then become periodic without a
> >    second way to create it.
>
> That is probably ok.
>
> > 2. Set Periodic Advertising Subevent Data is sent with hci_send_cmd()
> >    and answered from the Command Complete handler, as the PIN code and
> >    user confirmation replies are. Queued with hci_cmd_sync_queue() it
> >    waited behind the connection setup, and the controller refused the
> >    data as too late: it wants the data within its lead time, 40 to 50 m=
s
> >    on the controller I tested with. Is this acceptable, or is there a
> >    better way to send a command which must not wait?
>
> Weird, it should take that long for the kernel to schedule the
> callback. Maybe something else is holding the queue? Does it happen
> with the emulator as well or only on a real controller? We need the
> command complete/status in order to send commands but perhaps there is
> an entry waiting for a custom event to continue.
>
> > 3. The kernel does not check that the subevents of the answer are the
> >    requested ones, and does not split an answer over several HCI
> >    commands; the controller refuses what is wrong, and user space gets
> >    the error. Should the kernel do more here?
>
> It maybe worth doing some basic checks just to avoid wasting HCI
> command/event exchanges when it is clear that the parameters are
> invalid.
>
> > 4. The controller's Too Late error (0x46) reaches user space as the
> >    generic Failed. Is a MGMT status of its own wanted?
>
> Honestly, I have no idea how to treat these errors.
>
> > 5. The two events go to all MGMT sockets. Should they go only to the
> >    socket which added the instance?
>
> I guess we should follow what was done with extended advertising
> commands here, so if it was sent just for the socket that requested it
> for extended that should be valid for periodic as well.
>
> > 6. New in v2: an instance with a timeout which is periodic is removed
> >    as a whole when the timeout ends, train included (patch 3). The
> >    other way would be to refuse periodic advertising parameters for an
> >    instance with a timeout. Is removing it what you would expect?
>
> Yes, but only if the instance was created solely for periodic
> advertising. If it was first created separately (using the extend adv
> command) and then periodic advertising was programmed on top of it
> then it should probably remain.
>
> > Not in this series:
> >
> >  - periodic advertising data of more than one HCI command (252 octets);
> >  - Periodic Advertising Sync Transfer over MGMT (the tests send
> >    LE Periodic Advertising Set Info Transfer with HCI Cmd Sync);
> >  - connecting to a synchronised device through a subevent
> >    (LE Extended Create Connection [v2]);
> >  - the scanner side.
> >
> > A known gap: if the controller never answers LE Set Periodic
> > Advertising Subevent Data, its MGMT command stays pending, and the
> > answer to the next one is taken for it. The PIN code replies have the
> > same weakness; I have not solved it here.
> >
> > Patches 2 and 3 are needed by the others but stand on their own.
> > Patch 2: the controller refuses to remove an advertising set while
> > periodic advertising is enabled on it. Patch 3 changes nothing for an
> > instance without periodic advertising.
> >
> > Tested in two ways.
> >
> > With the BlueZ emulator: the BlueZ series (v3) adds the PAwR
> > advertiser to btdev and 33 mgmt-tester cases for the three commands,
> > among them a second instance, controllers without the features,
> > Remove Advertising and Set Powered off with a train running, an
> > instance whose timeout ends with a train running, and subevent data
> > which is too early, too late or sent in two commands at once.
> > mgmt-tester passes 562 of 562. Without patch 2 the removal and the
> > power off cases fail, without patch 3 the timeout case. The other
> > testers pass: iso 213, l2cap 152, sco 30, ioctl 28, mesh 10, smp 8,
> > userchan 4. No KASAN or lockdep reports.
> >
> > With a real controller, in QEMU: the Nordic SoftDevice Controller on a
> > simulated nRF52 (BabbleSim), with Zephyr's periodic_sync_rsp sample as
> > the responder. Plain periodic advertising: the train starts, its data
> > is set and changed while it runs, the instance is removed. PAwR: the
> > train starts, the responder is connected and synchronised by PAST,
> > 95 data requests in 8 s are all answered in time and the responses
> > arrive. An instance with a timeout and a PAwR train: when the timeout
> > ends the controller sends LE Advertising Set Terminated and goes on
> > with the train. Without patch 3 the data requests continue, and Add
> > Periodic Advertising Parameters for the instance fails with Busy
> > when it is added again. With it the train is disabled, the set is
> > removed, and the instance can be added again. An earlier state of the
> > PAwR patches, ported to 6.6, runs the PAwR exchange on an i.MX93
> > board.
> >
> > The Bluetooth code builds with W=3D1 without warnings. I could not run
> > sparse, a 32-bit build or an LLVM build here.
> >
> > The BlueZ side (doc/mgmt-protocol.rst, btmon decoding, btmgmt
> > commands, emulator and tests) is posted as
> > "[RFC PATCH BlueZ v3 00/12] Periodic advertising and PAwR over MGMT".
> >
> > Roland Schober (6):
> >   Bluetooth: hci: Add Periodic Advertising with Responses definitions
> >   Bluetooth: hci_sync: Disable PA before removing an advertising set
> >   Bluetooth: hci_event: Stop PA when an advertising set times out
> >   Bluetooth: MGMT: Add Add Periodic Advertising Parameters command
> >   Bluetooth: MGMT: Add Add Periodic Advertising Data command
> >   Bluetooth: MGMT: Add PAwR subevent data and response reports
> >
> >  include/net/bluetooth/hci.h      |  59 +++++
> >  include/net/bluetooth/hci_core.h |  20 ++
> >  include/net/bluetooth/hci_sync.h |   2 +
> >  include/net/bluetooth/mgmt.h     |  89 +++++++
> >  net/bluetooth/hci_event.c        | 115 +++++++++-
> >  net/bluetooth/hci_sync.c         | 104 ++++++++-
> >  net/bluetooth/mgmt.c             | 382 +++++++++++++++++++++++++++++++
> >  7 files changed, 767 insertions(+), 4 deletions(-)
> >
> >
> > base-commit: 738af1958d2e7205008ca818352199ae8e454509
> > --
> > 2.47.3
>
> Sashiko still has many issues:
>
> https://sashiko.dev/#/patchset/20261203221405.682222-1-rolandschober1968%=
40gmail.com
>
> It is probably more efficient if you watch its comments and quickly
> iterate over them until it is all green.
>
> --
> Luiz Augusto von Dentz
