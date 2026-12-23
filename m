Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798063921;
	b=BZV/nai7YceUo7M5Eh27AC7GyVhLHBfqpzf/lwW/7gVpsEZSntQmMzBHD1/m5CaGq8Ym
	 5cTZHneG9g/J6rlQktuWG6n/jTjHhGP2Wg6MwUvb7MFH/tJtZsdQCr+OUbBhpyxF8IFmc
	 Cbc1L9PNfYebpMNleyhZWg1jg1r/Ot81zTE6nfL2andf6LsM4VPOsG82xwNTpvwfory8e
	 k8dSC3zEGyj778KIHidijLqq2tUUv7L/2d7sW8Hi33trJrktIGyQ3Upl/3fO9mh13f1pE
	 Yloq5F45DVESYz/+wd4Gb4c+cobBmaym8FFvO5PhMmWb5gVoV9tMddwRbyJOD9jyViA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=nlPJ67xE4toFjFKHxNEa3FUK9oPp86w3DXwxnVRlCt8=;
	b=B0gbEoINZWjVkeMmeLSIz6+inYEnnXz+Z3gzlkrM6EeETzv6Aqn0U3Khf8mvLN2Cd1Qg
	 gwC17ULbF1TbJ7KRjXF5vs7rO7wJiY+OhlMOsQAywtS8Rn+mQh0vuByoup3isRd0Mzx4X
	 G23FgO4G9eDCrdngLDRfb6Cv3rapo7G4wIW+t/QITvjbLVkfEV33cGIMrDMJXjJP1SuJz
	 /t84wL3iwCM06zWA1wSL5uNryxSesHGFt9kQNQUSTIgYiUGnfMqlo/SDW9+L00b28dEY/
	 9kX7pcmSLVZOWAwNGlEu4EC0h2zadbSKdzuOyS06Q8bjlnsEZhrS8l+Un6wuiHg8KIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=har2cvcN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20327606A31F
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 22:12:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20327606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=har2cvcN
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-588b90147f1so1340037b6e.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 14:12:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798063920; cv=none;
        d=google.com; s=arc-20260327;
        b=qUrcpydX3zR6mBUknA2SqS/ElRivriQUBLSpsBgqVujysHxKLXfX8UB6a+gQMrWqwu
         cVxy6bIp+PO0LxcY/fAC9szVkIEbT1Bn0Jwr8HLmigACvtb0y12Zut14c9BNsl82zZEG
         S0NWjgDklSxiWdSEYgq4UjgGXRQIG5KGBNXs4h56Ql4ERPmTGmJN0BiatsUXjjrpaeYv
         inZxcTRbtO1FIxjuCth7DMalg3IUvVB2iRI6hNPZ4lT2b+jvfFfxmlYwY/XZhxoEep0m
         Dy5ozPKobjdjRnA9zAoVjiGd6T8rZ3Vjnj1oqShuKtuIkQE4zpVRMT+XaFoCZEOz2kh/
         wp0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=nlPJ67xE4toFjFKHxNEa3FUK9oPp86w3DXwxnVRlCt8=;
        fh=fJTvNhOwO3AM3tYUbNMUqA+BVc/up3gAa8zqoR5nDD4=;
        b=avlekUPHz76ua2icsfZ/3joLgidR1g1ZIPhxqGR6d/1g7R5XNTMaDJpSYd8ejZpZAr
         9+HJZ9sbLn8T8293Am6ast332nF1aLhsCK/6aOOFXTOqGu8pRAxsmu+t9GmmOmQVgwML
         UZ0q7Zu9PNNQ8gKTBeG3SpLm1X0zPQ6AGYOFUMRRcQAh30HComkbHrq1QvGjdXcNAcMJ
         oRep8CZJvDvUO5e6EozV4kQN0oHqrKPa4up9Ler73RcJbAvkWQN5mxnb2ds3whmV4cU5
         QQsOPVivSFmGofxr88womdVQUTPP9JNmeaulREPlGUO4eqduGphUSBt+T95YwhitBABq
         2nEQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798063920; x=1798668720; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nlPJ67xE4toFjFKHxNEa3FUK9oPp86w3DXwxnVRlCt8=;
        b=har2cvcN+rWlzI2ohQRNurhv6KDcLL5TZ/SJmDiADqAYn+kbjV21UQD+VFsMBzW0WX
         DrX29V2CE1PcJ+4NebL1qHy13eENMKqHk0u6TYljBtgFTwkhiuBN1TGsEJ0sN47qbZVK
         0kp/eEe4C1jP7ZxvcU11lPpBksYCUzl0vfwtl8xpP8f1zAHjQwY4oJ/oFvFZVhf24uXZ
         /a7hAl/Zfi+LYYlsw1PjlC04ZQQ7dSB6nDLbOlqZkRYypXNWd7TZiy4ry9gzWOMgSqXQ
         qjD/2ek0THP3l09lDEFqRU1T97FCN4rrcnYftL/eFY4RGVVpSAym6jHRaZeAW+0oCfzI
         omoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063920; x=1798668720;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nlPJ67xE4toFjFKHxNEa3FUK9oPp86w3DXwxnVRlCt8=;
        b=kwX4Ow/HfCKUMStiD2yHkJNyiCX5kA/Gk7vYiNLloysV/CIu1hwFZPP6/ctgIqARBi
         ekUdzef4ehjv7rWigw1HmCCnV7/WCfCvSBk50tEl5fWotpcwpwiSGCgEQkO9WExGtcXU
         oXpFTiLM5txaTIyPfoU4XKdb8uZY7wE3/vv6+iYTlMVRMwMHrb2giLKupzhK0Xo0SDnk
         Yxh5tAI+bpT61jnxr4hT7pqHIc52+PabND/UldwidHl0L+HU5ETZ4xQODc/nkDNyooZw
         LdQHxozWIZih/tkBQrFoIFhUedTT1NfVgx53zvqOhxGylyQ3UeftCHnpNh5THDJDzf9V
         01wA==
X-Gm-Message-State: AB4q+uFJDxs3hmB6U3Psi/zbPsP5rqfjXzrsjUbpobquxGabcu14z2mp
	6OrFQAB+vFkkrRxxraKTe2vEdh+P4gibPTvk5FC2YXnZc1a/o3Opc/SMCfHwp8XxlBgeRZk/wG/
	GPlEINXYLQHXhkVTtB0+gC3oxsS85XplK/X9mJXR5HQ==
X-Gm-Gg: AZFdTZf/yJxNNDTAZq+RJD/EJAiM61z32Nwn1wcjFEnj5zTrjn1btkbUDDMMq9kCGxX
	clzfCSGldssdZ6harBZA4612QSOUA5wZwvue1Kg/3OjTnwKpXJzjHid96lGFuWuCYYLX6Tnq51x
	0bUFueTZSJNp3WXw/NWFKrzDbboAJw7o6EYdDxJzxj9VazFtjTAGGtJMRXMie09wANWr2ZIUIVG
	HS7Zc21mYyRihXGR5T32Gighy/iTxrABuE4rYr0e+44PP6tyYE+gamA8K4P2TaZYxKO9qpO2z7o
	zUHV6xQK0Qjt65wfZ+AyF4RIAiISAkGqpmqDyjBuidZn1R5f2DDg0hwV9z0WBOsG1hZH9KhzVGn
	NQ8j608N2bylAyXu/fWL1IxRQkuJVkzi+zgdLA6KA20JYmx/Vqv2Zcw==
X-Received: by 2002:a05:6808:4f4e:b0:581:4c78:2907 with SMTP id
 5614622812f47-589a45222c1mr5754836b6e.31.1798063919898; Wed, 23 Dec 2026
 14:11:59 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 23 Dec 2026 14:11:59 -0800
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261223124020.355308-1-rolandschober1968@gmail.com>
References: <20261223124020.355308-1-rolandschober1968@gmail.com>
From: Kazem Firouzmandi <kazem.firouzmandi@gmail.com>
Date: Wed, 23 Dec 2026 14:11:59 -0800
X-Gm-Features: Aa3M54oUGkl7O3w16QsWnkBwpLbKZjH8XWzf9TOHgbhMvgxTNIrlV7yHgYhjfDY
Message-ID: <CAMuMMbpn1oqRLYhUu19zNbzrhVktp5Yjp6xrNcXR31S7yD+qAg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/6] Bluetooth: PA: Periodic advertising sockets
To: Roland Schober <rolandschober1968@gmail.com>
Cc: linux-bluetooth@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Roland,

I tested all six v2 patches on bluetooth-next 0c7c851510a2 (Linux
7.3.0+, x86-64 KVM), with no other kernel changes. I used BlueZ
5.88 at fc302ab6774c and a small BTPROTO_PA client that enables
the experimental UUID directly via mgmt.

The advertiser was an nRF54L15 DK over H4 at 1 Mbaud, running
Nordic's SoftDevice Controller with nRF Connect SDK v3.4.3
(Zephyr 4.4.2, HCI/LMP 0x11, revision/subversion 0x30cd).
The responder was a second physical nRF54L15.

Both 60-second PAwR runs used SID 1, four subevents 50 ms apart,
10 ms response slot delay, 4 ms spacing and four slots. I supplied
data for subevent 3 on request. The socket and btmon agreed on
the complete 27-byte replies in subevent 3, slot 3:

  Interval    Replies    Time to first reply
    200 ms        214                14.37 s
    400 ms         79                27.37 s

These are counts from one run each, including acquisition time.
All 300 and 150 LE Set Periodic Advertising Subevent Data commands
respectively completed with status 0.

One close() detail came up in both runs. I stopped after answering
the last data request and closed immediately. send() succeeded
301/151 times, but the trace showed 300/150 commands. The last
request was followed directly by LE Set Periodic Advertising
Enable (disable). This looks consistent with pa_subevent_data_sync()
skipping queued work once the train stops. Would it be worth
documenting that close() can discard a queued send?

Plain PA data worked and recv() returned EOPNOTSUPP. A second
train returned EBUSY, and a nonzero reserved byte and out-of-range
subevent each returned EINVAL. I could start a new SID after close.
Powering off with a train active gave SO_ERROR = ECONNRESET.
On close and power-off, btmon showed periodic advertising disabled
before extended advertising was disabled and the set removed.

With unmodified mgmt-tester, 529/531 passed. Only the two Read Exp
Feature cases failed, as you noted.

Thanks,
Kazem Firouzmandi

On Wed, 23 Dec 2026 13:40:14 +0100, Roland Schober
<rolandschober1968@gmail.com> wrote:
> Hi Luiz,
>
> this is v2 of the socket for periodic advertising [1], with the
> findings of Sashiko on v1. BTPROTO_PA, advertiser side only, plain
> periodic advertising and Periodic Advertising with Responses (PAwR).
> A socket is one train:
>
>   bind()        controller and advertising SID
>   setsockopt()  BT_PA_PARAMS, BT_PA_ADV_DATA
>   connect()     to BDADDR_ANY: start the train
>   sendmsg()     periodic advertising data, or with PAwR subevent data
>   recvmsg()     with PAwR: subevent data requests, response reports
>   close()       end the train
>
> One train per controller, and nothing else advertises while it runs.
> Suspend, power off, Set Low Energy off and the close of the controller
> end it with an error on the socket.
>
>  1    The fix sent on 27 November [2].
>  2    The HCI definitions of PAwR.
>  3    The socket: start and end of a train.
>  4    The exclusion of other advertising while a train runs.
>  5    sendmsg() for the periodic advertising data.
>  6    PAwR.
>
> Changes since v1:
>  - The train has no PA_LINK anymore, and patch 3 of v1, a PA_LINK
>    without ISO buffers, is gone. Through the connection the end of a
>    train was queued, and ran after the controller was suspended or
>    closed. Suspend, power off, Set Low Energy off and the close of the
>    controller now end the train themselves, before they go on.
>  - The advertising set of the train is added when the start runs,
>    after what was queued before connect(). A queued mesh transmission
>    keeps a train off as well.
>  - The stack does not restart advertising next to a train after a
>    disconnection, a scan or Set Connectable, and a disconnection does
>    not make another instance the current one. A set which cannot be
>    resumed ends the train.
>  - sendmsg() queues one message of a socket at a time and reads the
>    number of subevents once. Without subevents, recvmsg() fails with
>    -EOPNOTSUPP instead of blocking.
>  - struct bt_pa_params has a reserved octet instead of padding. The
>    fields of the subevents are 0 without subevents.
>  - On a controller with one advertising set, the start writes the data
>    of the set even if the socket has none.
>  - Patch 1 disables periodic advertising before the set, and for any
>    number of sets.
>  - Set Experimental Feature reports a failed registration.
>
> Tested with pa-tester, a BlueZ tester which I will send once the
> socket is applied; until then, two Read Exp Feature cases of
> mgmt-tester fail, as the list has one more UUID. Also tested with the
> other testers, with a simulated Nordic controller, and with an
> nRF52840 as the controller and an ESP32-C6 as the PAwR responder.
>
> [1] https://lore.kernel.org/linux-bluetooth/20261222140718.653612-1-rolandschober1968@gmail.com/
> [2] https://lore.kernel.org/linux-bluetooth/20261127213437.121157-1-rolandschober1968@gmail.com/
>
> Thanks,
> Roland
>
> Roland Schober (6):
>   Bluetooth: hci_sync: Disable PA before removing an advertising set
>   Bluetooth: hci: Add Periodic Advertising with Responses definitions
>   Bluetooth: PA: Add periodic advertising sockets
>   Bluetooth: Keep other advertising off the train of a PA socket
>   Bluetooth: PA: Set the periodic advertising data with sendmsg()
>   Bluetooth: PA: Add Periodic Advertising with Responses
>
>  include/net/bluetooth/bluetooth.h |  37 +-
>  include/net/bluetooth/hci.h       |  59 ++
>  include/net/bluetooth/hci_core.h  |  13 +
>  include/net/bluetooth/hci_sync.h  |   6 +
>  include/net/bluetooth/pa.h        |  59 ++
>  net/bluetooth/Makefile            |   2 +-
>  net/bluetooth/af_bluetooth.c      |   4 +
>  net/bluetooth/hci_conn.c          |   7 +
>  net/bluetooth/hci_event.c         |  68 ++-
>  net/bluetooth/hci_sync.c          | 144 ++++-
>  net/bluetooth/mgmt.c              | 107 +++-
>  net/bluetooth/pa.c                | 939 ++++++++++++++++++++++++++++++
>  12 files changed, 1427 insertions(+), 18 deletions(-)
>  create mode 100644 include/net/bluetooth/pa.h
>  create mode 100644 net/bluetooth/pa.c
>
> --
> 2.47.3
