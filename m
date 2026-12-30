Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798632991;
	b=x1nTMnnAgjePoz9cMYKHBTvloJ7GdyJczw0wjXTq99ijGwWvE9yHXLgHMbrTuhZTB7Hu
	 DconWt3hyXhZ2lMHGtLiaC8YFeuZ5AnMq2QFWohLZ3JnsePzSs1VxHk8pUwfnW21JZ+04
	 g7OujCo3GVFXwFZWfq+GcTW8FiATPWJOrPpuAnq4Dh4aqzepEhNaXS/CDAfXsjjzjKPJL
	 iZ54egxDLORJX+SF9d3Qd5Jk/ylauBGoAyKhVatJjWpR60mqT4nJRNY/J2UZQEOzYaaD9
	 XTOG/q6NTd0Hr+gLWsVBGLxX7p/7qtny4Noa94zDo8OhOUoRyyhEDm1kfl+v0wqmEDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Vj9NENGAvxceDr8au582b2Qbmuf0G2lC1oxlYVN/bKE=;
	b=xGYuadGdFSxZ1RuisOZjdb9eeQg+fXRbfMuRM54NNMNzGarzBmXIudVZpApTopCREyrj
	 T5gmWwccOQ/lHUs2ZFMkU0EaexonagOteiMGoucFuPG1I+LB8OPOs1EqDXuUncrYUJTw2
	 R/BEnTPT7p9obAHS9ov1MLshC/76QWC9I0wGvAWvAAlk5XzNcXPi0B6L1DUKvnotCTCOl
	 96JXARhBzn8gq1/hcpJ/XGzhgJIggzATv+WupGNGmbS7EY7TI+vR2Td5vds/F3AUp0nDw
	 Qe0ScYT8pEd6n0tAVV2VArmlkEQnts3ZOX6wON/dYybZ+L3lA5W2+waYXulfVJ1dayA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lenccuAI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA96A606A683
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 12:16:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA96A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lenccuAI
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c56bff4a22cso117985166b.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 04:16:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798632989; cv=none;
        d=google.com; s=arc-20260327;
        b=jT3n46WulUImWL12TE5cZjNiMN+erolZmKaFFW7ohj6pRZq7ctr+Xlnz4RT+NkfKbF
         PT6HRRg2V3Pwbgp9BV5wQm37Zz8SHzT56Jc+xUBxznNW/EouUSvhoJXle+6OJRjF+8T9
         uoaUYeYo605lTFDPdTweGZSGC8HAnpPZsEP49pFG8NbXx4r13tnMjwQhqCD/Se7HrQ2D
         IGEnFqPyCL/9ColdpLuo+jQk7DbcN4NlOyYPK4KyZGR/vyIziLWTBLmhHIu1/AhfQFHz
         lIUiufDR/aTDa0gWekToBkAm7e13VkHW9Q8OPqQfb3XapvCSR6yeoxNCkibO1+JDGrFk
         hzpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Vj9NENGAvxceDr8au582b2Qbmuf0G2lC1oxlYVN/bKE=;
        fh=tIAZb4r3Jtj8kQEZ4KskWdxf0tKD7xhtkHwfB5zgsUU=;
        b=mQ4uB1eoi+zQW0Goy3vEnmjGDxf8BHw0Jbt/8L8kyuQ7/OgB96BqcH4qSuUoHl+7H0
         AYVnKnv2hAbmTgjz7TOPPFfed3l8dOzK0DhxZE2Uj9z0e8rGRbMRgTpLSszPOg/rc293
         ufJRes8foe7MvKkHkRVJ32+uDkCflEZ5A06TuMJXun2y9d/jKQM/9W5m3eYE2wJ9tva5
         x6kPXF/lw5UZPtnywdRcqFMYs+sHR8oYbpHfPxStdNayzR3sgo9hoFf4R4HyfjS1Rt82
         /JAq0NBw0n1a9+tSEwNpWC8jM7qR8CCyzgUHi0Kh4hmJsyrVl85FjUZEWB/hmmnFLl0C
         gnDw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798632989; x=1799237789; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vj9NENGAvxceDr8au582b2Qbmuf0G2lC1oxlYVN/bKE=;
        b=lenccuAIhusTEF69r7iSX4gB1qwdlFATEp7xAbgdrg3MVSx2YCt+XZSeKMKMjtGlCq
         6FNIjM4N7edrwBXIdvyg2tngnSWske/ajlTj6pG5nYWO1kSueQkRu4VYmeNctNLDzfgW
         b6laCtg688DXg93JY7yqIuDVWiYPtevexBIFktN3nTBd4knPxsD110Zyt8bf/Rrn8Z6I
         i7YM+uklVqR79VeolUeXfHp+Ln0sBmf8GHq2wIIKdTz8k765VgkdKx4CJsGbQqlipJcG
         oDRO8GrIOaeVq0VkqbgoygrCA6p+IVMsaCUSiffMBv59mLgJE3uvFDMzX2tM0tesiSd4
         rXMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798632989; x=1799237789;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Vj9NENGAvxceDr8au582b2Qbmuf0G2lC1oxlYVN/bKE=;
        b=yuPfBGIbdbdK18En9X1nWPPy4ySCwWWCn+rZcUnlD9z8ESq8KC7H5ZCTieqt0mNGcb
         n0iFtW+5cxWILmENpJ3bkASDeMlL2K+yZDtYFk1LrJuJb4sPX/mw30HioZe0ftjQGAer
         jbhmLQDmRxkSJiNr4150vI5yXDMjH8tjvcb81b/3SA+ugUaxImuD9tAwmSCnwloF5udU
         gxVPhkqepExaQ226STTk2D5DMS9+FIXHxqSghx5YXAjMvMvvRLIubLclkStvzh22EDJE
         aY9XLXLUyJCfsZ1YyM9qEq5SWGTDMv0fkUttoPtvU3cgjnzBqp9eWwJIxt5Z6KLEkpF9
         0PKQ==
X-Gm-Message-State: AB4q+uGZ9uzhYUcb55/1xvsYxQ7kNZZSFoNa9yBbR8wTE5MtpRjR+HxG
	qKyiyygLCCpBoBWa/i7YDoN9/aF/NXKWbm5tA98SVE5NDTDRdTO2PRW4647ts+KFjvDG8yysnQ0
	vb05vg3r0IU+KhtjQvAl+zvDeNmqClQnJZoVK
X-Gm-Gg: AZFdTZfZD08Nw2Xd67uMNKjr/9fQscXmklJt+v+UcZpBLsUQQ1BI+HvjKf6Hw+n9TtU
	wgykUKR7WNCpQ394BSQAbRm2F4W/xXMJtO6wdpiZzNgKbRk4Aljf9B2t8D6VGzVekg5UJqG4Fvl
	XYOmsnvWSodRtOpi9dwZ/I8UlPfEx8z9uSij0grkVHYceO7bcwWUQAaVgxwtyGoHgcEiQgOJWqx
	Qhd6w4sfmOzz64a0k0vu0Vlxb7oUxFqfFQuozdmlDJJmfKCTSr36EUvlR3p/WJeNQDl6lXuczTT
	EKt3/V3Tn5YfdbLTY85Wk+odvlChm0WmBo9DY6lMz3bum/2IOPco1/pYD/HXiT3ZyMILFdPuM7h
	iAJ7XtEerBvZBIssfR4n5xqJ0YKeXk3noLk4VC2EHCz8VYtIg/hI2u2kWZbCs/XqhoquUTtLc/b
	AeWQoInuT0sPRY7PA/wdVzWsrzk3Ic6Pyf2BbD
X-Received: by 2002:a17:907:3a4a:b0:c56:c628:864d with SMTP id
 a640c23a62f3a-c59ea5fc8d3mr1584100666b.1.1798632988759; Wed, 30 Dec 2026
 04:16:28 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230085422.1462650-1-rolandschober1968@gmail.com>
In-Reply-To: <20261230085422.1462650-1-rolandschober1968@gmail.com>
From: Roland Schober <rolandschober1968@gmail.com>
Date: Wed, 30 Dec 2026 13:16:17 +0100
X-Gm-Features: Aa3M54opKeG9asswdB_U8SnGPq1WlmSv0M5w43sxzvjfJY_ByF8qfKgSND1r_QU
Message-ID: <CAC3RtN-cc+qofjC-vL98A4FJr-+FjQsvyAPCid9+4LG8VpBfOw@mail.gmail.com>
Subject: Re: [RFC PATCH v9 0/6] Bluetooth: PA: Periodic advertising sockets
To: linux-bluetooth@vger.kernel.org, 
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Kazem Firouzmandi <kazem.firouzmandi@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Luiz,

this series is the BTPROTO_PA socket for periodic advertising,
advertiser side only. Sorry for the nine versions since Dec 22: most of
them answered the Sashiko findings on the one before. It has settled
now. v8 and v9 changed a few lines each, and Sashiko reports nothing
new on v9: only known limits and three smaller points which I left as
they are.

Could you have a look when you find the time? The interface is in
include/net/bluetooth/pa.h (patches 2, 4 and 5), the rules next to
other advertising are in patch 3.

The BlueZ side is on the list as an RFC, to show how the socket is
used: the emulator changes and pa-tester with 269 cases, which all
pass on v9:

https://lore.kernel.org/linux-bluetooth/20261230120737.1566024-1-rolandschober1968@gmail.com/

Thanks
Roland

Am Mi., 30. Dez. 2026 um 09:54 Uhr schrieb Roland Schober
<rolandschober1968@gmail.com>:
>
> Hi Luiz,
>
> this is v9 of the socket for periodic advertising [1], with the
> new finding of Sashiko on v8. BTPROTO_PA, advertiser side only, plain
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
> Suspend, power off, Set Low Energy off and a reset or the close of the
> controller end it with an error on the socket.
>
> Changes since v8:
>  - An LE connection attempt as peripheral which is queued behind the
>    start of a train is refused: the timeout of its directed advertising
>    disabled the set of the train.
>
> Known limits, the first three as before this series:
>  - If the disable of a pause is cancelled or times out, but the
>    controller has run it, the sets stay disabled.
>  - Set Advertising off which runs during a pause is undone at the
>    resume: connect() fails with -EBUSY until it is sent again.
>  - Advertising can stay paused, and connect() fails with -EBUSY then:
>    after a discovery with privacy which ends by its timeout (the set of
>    a running train stays disabled, unless an inquiry follows the scan),
>    and after a reset or the close of the controller during such a pause.
>  - After a power off between suspend and resume the controller still
>    counts as suspended: connect() fails with -EBUSY until the next
>    resume.
>  - A train which the controller refuses to end, or whose end is
>    cancelled, stays, without its socket, until the next suspend, power
>    off, reset, Set Low Energy off or close of the controller; its set
>    stays disabled after a pause.
>  - With privacy on a controller without LL privacy, the set of a train
>    keeps its address past the timeout, as an advertising instance does.
>  - connect() does not look for periodic advertising which a closed BIG
>    has left enabled on set 0x00: HCI_LE_PER_ADV is not cleared when the
>    controller is reset or closed, so a check would refuse a train
>    without a reason.
>  - The SoftDevice Controller of Nordic refuses LE Set Address
>    Resolution Enable during periodic advertising, which Core 6.3
>    permits (Vol 4, Part E, 7.8.44): Start Discovery fails with Busy
>    while a train runs, unless address resolution is off.
>
> Set Advertising with a static address fails on set 0x00 without this
> series as well; the fix is a patch of its own [2]. So is the fix for Set
> Advertising which does not come back after a power off or a reset [3].
>
> Tested with pa-tester, which I will send for BlueZ once the socket is
> applied (until then two Read Exp Feature cases of mgmt-tester fail, as
> the list has one more UUID), with the other testers, and on an nRF52840
> with one and two advertising sets against an ESP32-C6.
>
> [1] https://lore.kernel.org/linux-bluetooth/20261229205753.1380167-1-rolandschober1968@gmail.com/
> [2] https://lore.kernel.org/linux-bluetooth/20261228081652.294075-1-rolandschober1968@gmail.com/
> [3] https://lore.kernel.org/linux-bluetooth/20261228075744.257774-1-rolandschober1968@gmail.com/
>
> Thanks,
> Roland
>
> Roland Schober (6):
>   Bluetooth: hci: Add Periodic Advertising with Responses definitions
>   Bluetooth: PA: Add periodic advertising sockets
>   Bluetooth: Keep other advertising off the train of a PA socket
>   Bluetooth: PA: Set the periodic advertising data with sendmsg()
>   Bluetooth: PA: Add Periodic Advertising with Responses
>   Bluetooth: MGMT: Add the PA socket experimental feature
>
>  include/net/bluetooth/bluetooth.h |   80 +-
>  include/net/bluetooth/hci.h       |   60 ++
>  include/net/bluetooth/hci_core.h  |   14 +
>  include/net/bluetooth/hci_sync.h  |    6 +
>  include/net/bluetooth/pa.h        |   79 ++
>  net/bluetooth/Makefile            |    2 +-
>  net/bluetooth/af_bluetooth.c      |    4 +
>  net/bluetooth/hci_conn.c          |    7 +
>  net/bluetooth/hci_event.c         |   84 +-
>  net/bluetooth/hci_sync.c          |  213 ++++-
>  net/bluetooth/mgmt.c              |  176 +++-
>  net/bluetooth/pa.c                | 1282 +++++++++++++++++++++++++++++
>  12 files changed, 1986 insertions(+), 21 deletions(-)
>  create mode 100644 include/net/bluetooth/pa.h
>  create mode 100644 net/bluetooth/pa.c
>
>
> base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
> --
> 2.47.3
>
