Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796395848;
	b=bBouNu0QXXEBrjvhRrreXt8KIB9AeWT0GtPcYQdA0WQfImCcj1dCJa79jyt5fBedTzGq
	 eo9FXIMhwJLZj6JR9l+bA1/har1u1VckmxcjVYM1GxwRVRfP3VPI0INFki/rrEBZDoHi3
	 CcepTacc4SRODw7iMsQeBkv5FRci4Xo0QFzJOsisIp/IjAtd8wXWpl27QYMwkRVgwUxPk
	 MAXyGv/TQshTEsE7qxxz6cpyHIYfUE7wlBz0tgoQs5b+OYED4IKNgqpPOscSuiz376Zc3
	 5ryd6QOm5O532Av1Y7ff8EWUGTZr8qlNwSCf370AO53CgiR4vmALzBrnoo1tnJ6wMbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=/yFGuKgyb9Py4iO5Mjo2kUk2EBExYQM47x/M0v5jANM=;
	b=BrjQVqbIJDP6jTjVDw3qNnISuNAO04VgKgYPM+QNiQ3f2rqNmMmuk8rbx8d/e9s/8ptt
	 PgZ67q5KFaMo/XMzQWIwDvN4vtwP/W6Mqxl/73mM3OtAgakkYwsxrSxR+WJYcefqisD4D
	 mCNllRugTSrHEH4X85ryL+ci/4dN0uHHRi/qpiV3RCLYII6+cl6ZZSs2ZujBKrnpQf6ty
	 jQMgZb9hgsAParFCpqktK7qgwJur6APzJdSkDq2WHZa40g+Wpafya2Oze+//EY8kJRtgY
	 PKUvSle3AAVAf5oEoDb/rbXscKP4A8zn8Z2KuCpU4+l4pP/P9wdDNtGMfkw/JkeSxQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pEwXU9Tl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40286606A322
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 14:50:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40286606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pEwXU9Tl
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67990a45e02so942848d50.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 04 Dec 2026 06:50:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796395847; cv=none;
        d=google.com; s=arc-20260327;
        b=mEM9CqtReEmDtNH/w21xSjM9EDn5TrxqkPXru2LdFj7kiJjdkmmOFehezjilotksHa
         pqGLPFxATljx3BIQJ9s8ByTjsEs5zFBShWheFOwYbCSieurS/LdmHXY2MDqcEcptF+Ln
         AFo1zAKXlFWm0fImAH1p0ebBxiZqv1CuJyAIP/L/nHWL3bv6NOtnJ5082tfQXJo9IsTO
         NGJlDQ9UGNWNxwsUC5uW8FnlXGZ5aCF89JgNpnivxFN6i0nw2JXG+Pk4t0UsBTTRzTeV
         3H5rPE4ha/m2HE8JWKjOcrwspm1hNmn5tnxrhoRNT65wRur0bN5y3yibAft/qlNuGqPF
         UssQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/yFGuKgyb9Py4iO5Mjo2kUk2EBExYQM47x/M0v5jANM=;
        fh=fJTvNhOwO3AM3tYUbNMUqA+BVc/up3gAa8zqoR5nDD4=;
        b=XDptsSoALwZrufR2dMyUPl7OdsKDlJIeDgxGa7x1/927Up3M9xTV8wNqV6dZpIZWD/
         6RFKC7dX9TZeadR9Ar31TxXpL98KGvseE4TBJ1Y8XUimIDAKFeywf9YwzKuKEikCU7xt
         BsxCBdGh3bhj3SbMXsr7Ieay7oADfg/q3JX2LFKqLDAqd7AybQsl5WLUV+Lvw/wrVDJc
         wXjQN8tmjTCXTLDxrZgaC1efUTEs2jnUD0BptyIUdcXUolrpzvI/7MdnHR6xjmbXgjFx
         BxaMvPwAGBr+Dculy93hHjXLu6ZaYy3+NIjJIvq6CSvZl0NISzsALdRnkdzpWETfah2h
         mGbg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796395847; x=1797000647; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/yFGuKgyb9Py4iO5Mjo2kUk2EBExYQM47x/M0v5jANM=;
        b=pEwXU9TlQKJLvn8Urg3Q4LkyCVqFTWXgAqgYDAUl0ZOOopJwk7ebMayk/9+3Owi2Pl
         iqt0wZeA+CCziz/FxRkc4kCfXewxucUy+wesei80ethggOdlGs6fnp5UgxGnPVQnXJW6
         lWUPMMJxAxoZmlbZNcGIPs0EcbVDGJc4dW5Tf81w/ptNOtSJipjo9VxHIWM8kYwIeWE1
         WUzrVUWFsvAraQZQszgh4Mxdl82kf27sdHSWjNwsdzrA4YVJASRw0RUXCq0t0vjR7tyt
         HWTU2eGNerIoaaTrgIOob+wR8gCbuI+3d59/J/9V5rLOFIFPZ598PycEE9BOUoh9WRG/
         bwMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796395847; x=1797000647;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/yFGuKgyb9Py4iO5Mjo2kUk2EBExYQM47x/M0v5jANM=;
        b=HeST23/BwI6JLDYWIRDTo7N4L9ickGocuKp4v1gJ+tjjKelzITqYIGrdusUr3jORwI
         8rCpZlLnvSf4CrhJzETBvbJmmhbVCbmUKOhUMaAKrtzbpNNxDs385GDdAr8LLBmuF3Yp
         2TzOD5Wan1quPAQb2L1K7wGonMCWqBGEhjLXeHjL5yNkDcDuFdfVFuOZ7TPQiKKf7lwM
         opdYNe0HFxQTwTFuqHUhuYLvoUQjO4nD+BQ2yBNwDKvsqy91vZVHayvyfEgwVYfDBPqw
         l/viiDJU4usEa8nM9wKIwzkiN3NlTfuleLCyUje/Urs/J1KclyRuidumQyxRcqw3AZkd
         ZahQ==
X-Gm-Message-State: AB4q+uEyUgj1p5B+c7S/1RYXTaSC0bfFQ6IfnAMJsTCbQKO0mteRUV80
	WOCnc860Zm3GxZSdjOJ5sDootWFo+XXJ004QGza5riauThLpz0qgjGAZciJYMYD/7MRAYed8RmZ
	/cCb4or+7aRFhigJ6d/ZBNhopk3GP+bs=
X-Gm-Gg: AZFdTZe1GOxDmyl4Y+qI49xnJkdVLhc7WJKWwAye8yMnEQ++/IHLwB38g4Sl/qtPWZb
	1v5E4HmjOmsM8Jq6Di1m+slulSAQZ6mrR+oei4Gt2ArO1A4Bkh+4NrCEEZgWSvBR8BXcZSRKbXW
	eR8uYJctbWoE6pRJClaxolONGJUJ2Huir4EjMG6y3QPOyYwHMqxr6YF2MqJDU/0DoRgBYvnXvbu
	xxWIQzMclWkoVagnee/zBdwSXJpyj8cSo0tkSRVfOpZWKj/C1+e7qqMFCs9EqvJwH5+3nuoIBT7
	V+o/7/pkjPY/l1X3UvsPUSz6u7BaCl6juklaBdE8/G8NntprjyzBDPRT55zHsPyvzj1Xi/bgj1H
	GX+ECv7/zH3zxnKSiyyPzo2UjvqiA/BY0WfCZUd3OWb7ozImi+GdFUREwuPsPthZI1461lzwAXE
	ev8S3tYtyM1Mx3eOw/JKbCYy0y0XpmPRJgMyH3JtxYAc6kAJwI9VBWMval
X-Received: by 2002:a05:690e:140b:b0:67d:f50b:d848 with SMTP id
 956f58d0204a3-67f6ec95f83mr1480299d50.38.1796395847145; Fri, 04 Dec 2026
 06:50:47 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203221405.682222-1-rolandschober1968@gmail.com>
In-Reply-To: <20261203221405.682222-1-rolandschober1968@gmail.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Fri, 4 Dec 2026 09:50:35 -0500
X-Gm-Features: Aa3M54oMKtSYJ9yPR82OtM1xirEjz2hNNivuxN0TX40JJtp6K0TMuQMZiZLS8fc
Message-ID: <CABBYNZ+fQuVq+j5=WLF5ei+KTK8EVZPkpozMuf01xODt+dD6Lg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/6] Bluetooth: Periodic advertising and PAwR over MGMT
To: Roland Schober <rolandschober1968@gmail.com>
Cc: linux-bluetooth@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Roland,

On Thu, Dec 3, 2026 at 5:14=E2=80=AFPM Roland Schober
<rolandschober1968@gmail.com> wrote:
>
> Hi Luiz,
>
> v2 of the RFC for periodic advertising and the advertiser side of
> Periodic Advertising with Responses (PAwR) over MGMT. The interface
> is the one of v1, and the questions on it are still open; v2 fixes
> one more case in the kernel, which the review of the BlueZ series
> brought up, and is rebased onto bluetooth-next.
>
> Changes in v2:
>  - New patch 3: an instance with a timeout and periodic advertising.
>    When the timeout ends the controller stops the advertising of the
>    set, and the kernel freed its instance. The periodic advertising
>    went on in the controller, and nothing stopped it any more. The
>    kernel now disables it and removes the set.
>  - Patch 2 is the fix I sent on its own after v1 ("Bluetooth:
>    hci_sync: Disable PA before removing an advertising set"), with
>    that commit message. The code is the one of v1.
>  - Rebased onto bluetooth-next. Patches 1 and 4 to 6 are unchanged.
>
> v1: "[RFC PATCH 0/5] Bluetooth: Periodic advertising and PAwR over
> MGMT"
>
> The interface (patches 4 to 6):
>
>   Add Periodic Advertising Parameters (0x005d)
>       Makes an instance created with Add Extended Advertising Parameters
>       periodic, before Add Extended Advertising Data enables it. With a
>       number of subevents it is PAwR, without it is plain periodic
>       advertising.
>   Add Periodic Advertising Data (0x005e)
>       The data of a plain periodic advertising train.
>   Periodic Advertising Subevent Data Request event (0x0035)
>       The controller asks for the data of a range of subevents.
>   Set Periodic Advertising Subevent Data (0x005f)
>       The answer: the data of one or more subevents, in one HCI command.
>   Periodic Advertising Response Report event (0x0036)
>       The responses received in the response slots of a subevent.
>
> The parameters and the entries are those of the HCI commands and
> events, in their units; the advertising handle is replaced by the
> instance.
>
> Questions:
>
> 1. New commands, or flags and parameters added to Add Extended
>    Advertising Parameters and Add Extended Advertising Data? I chose
>    commands of their own because the existing ones have no room for
>    the parameters, and an instance can then become periodic without a
>    second way to create it.

That is probably ok.

> 2. Set Periodic Advertising Subevent Data is sent with hci_send_cmd()
>    and answered from the Command Complete handler, as the PIN code and
>    user confirmation replies are. Queued with hci_cmd_sync_queue() it
>    waited behind the connection setup, and the controller refused the
>    data as too late: it wants the data within its lead time, 40 to 50 ms
>    on the controller I tested with. Is this acceptable, or is there a
>    better way to send a command which must not wait?

Weird, it should take that long for the kernel to schedule the
callback. Maybe something else is holding the queue? Does it happen
with the emulator as well or only on a real controller? We need the
command complete/status in order to send commands but perhaps there is
an entry waiting for a custom event to continue.

> 3. The kernel does not check that the subevents of the answer are the
>    requested ones, and does not split an answer over several HCI
>    commands; the controller refuses what is wrong, and user space gets
>    the error. Should the kernel do more here?

It maybe worth doing some basic checks just to avoid wasting HCI
command/event exchanges when it is clear that the parameters are
invalid.

> 4. The controller's Too Late error (0x46) reaches user space as the
>    generic Failed. Is a MGMT status of its own wanted?

Honestly, I have no idea how to treat these errors.

> 5. The two events go to all MGMT sockets. Should they go only to the
>    socket which added the instance?

I guess we should follow what was done with extended advertising
commands here, so if it was sent just for the socket that requested it
for extended that should be valid for periodic as well.

> 6. New in v2: an instance with a timeout which is periodic is removed
>    as a whole when the timeout ends, train included (patch 3). The
>    other way would be to refuse periodic advertising parameters for an
>    instance with a timeout. Is removing it what you would expect?

Yes, but only if the instance was created solely for periodic
advertising. If it was first created separately (using the extend adv
command) and then periodic advertising was programmed on top of it
then it should probably remain.

> Not in this series:
>
>  - periodic advertising data of more than one HCI command (252 octets);
>  - Periodic Advertising Sync Transfer over MGMT (the tests send
>    LE Periodic Advertising Set Info Transfer with HCI Cmd Sync);
>  - connecting to a synchronised device through a subevent
>    (LE Extended Create Connection [v2]);
>  - the scanner side.
>
> A known gap: if the controller never answers LE Set Periodic
> Advertising Subevent Data, its MGMT command stays pending, and the
> answer to the next one is taken for it. The PIN code replies have the
> same weakness; I have not solved it here.
>
> Patches 2 and 3 are needed by the others but stand on their own.
> Patch 2: the controller refuses to remove an advertising set while
> periodic advertising is enabled on it. Patch 3 changes nothing for an
> instance without periodic advertising.
>
> Tested in two ways.
>
> With the BlueZ emulator: the BlueZ series (v3) adds the PAwR
> advertiser to btdev and 33 mgmt-tester cases for the three commands,
> among them a second instance, controllers without the features,
> Remove Advertising and Set Powered off with a train running, an
> instance whose timeout ends with a train running, and subevent data
> which is too early, too late or sent in two commands at once.
> mgmt-tester passes 562 of 562. Without patch 2 the removal and the
> power off cases fail, without patch 3 the timeout case. The other
> testers pass: iso 213, l2cap 152, sco 30, ioctl 28, mesh 10, smp 8,
> userchan 4. No KASAN or lockdep reports.
>
> With a real controller, in QEMU: the Nordic SoftDevice Controller on a
> simulated nRF52 (BabbleSim), with Zephyr's periodic_sync_rsp sample as
> the responder. Plain periodic advertising: the train starts, its data
> is set and changed while it runs, the instance is removed. PAwR: the
> train starts, the responder is connected and synchronised by PAST,
> 95 data requests in 8 s are all answered in time and the responses
> arrive. An instance with a timeout and a PAwR train: when the timeout
> ends the controller sends LE Advertising Set Terminated and goes on
> with the train. Without patch 3 the data requests continue, and Add
> Periodic Advertising Parameters for the instance fails with Busy
> when it is added again. With it the train is disabled, the set is
> removed, and the instance can be added again. An earlier state of the
> PAwR patches, ported to 6.6, runs the PAwR exchange on an i.MX93
> board.
>
> The Bluetooth code builds with W=3D1 without warnings. I could not run
> sparse, a 32-bit build or an LLVM build here.
>
> The BlueZ side (doc/mgmt-protocol.rst, btmon decoding, btmgmt
> commands, emulator and tests) is posted as
> "[RFC PATCH BlueZ v3 00/12] Periodic advertising and PAwR over MGMT".
>
> Roland Schober (6):
>   Bluetooth: hci: Add Periodic Advertising with Responses definitions
>   Bluetooth: hci_sync: Disable PA before removing an advertising set
>   Bluetooth: hci_event: Stop PA when an advertising set times out
>   Bluetooth: MGMT: Add Add Periodic Advertising Parameters command
>   Bluetooth: MGMT: Add Add Periodic Advertising Data command
>   Bluetooth: MGMT: Add PAwR subevent data and response reports
>
>  include/net/bluetooth/hci.h      |  59 +++++
>  include/net/bluetooth/hci_core.h |  20 ++
>  include/net/bluetooth/hci_sync.h |   2 +
>  include/net/bluetooth/mgmt.h     |  89 +++++++
>  net/bluetooth/hci_event.c        | 115 +++++++++-
>  net/bluetooth/hci_sync.c         | 104 ++++++++-
>  net/bluetooth/mgmt.c             | 382 +++++++++++++++++++++++++++++++
>  7 files changed, 767 insertions(+), 4 deletions(-)
>
>
> base-commit: 738af1958d2e7205008ca818352199ae8e454509
> --
> 2.47.3

Sashiko still has many issues:

https://sashiko.dev/#/patchset/20261203221405.682222-1-rolandschober1968%40=
gmail.com

It is probably more efficient if you watch its comments and quickly
iterate over them until it is all green.

--=20
Luiz Augusto von Dentz
