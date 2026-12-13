Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797191786;
	b=GMm9IKdnd2UkOx5GfSd7Ttb7hfm8lWpzKvOBoja3On2Fa7CC8n+cYbloNgRyeV9MGkeJ
	 5w0O+thtKyvaoVXt4apZUdbe857xuDzUIDqVmqwDGHwETfBUXdhkr67j+0I1uvw829fuR
	 3HzzRHj/IyeMcYDRk7Az0CMoac5lYJ/BekXDbmD2UHUXzuRsL91hT0eQXFysyWqUoAuYU
	 bORJWlAeVPj9IqzFRERCSNC8IV9AmMehCnwuVlshDwiLtYXIW7Arcw86SKtaT1yAunZzx
	 1fJytPWzf0OIjE4UhwBy38xtuBme9B9OOGvPnB7ZlhV4Z171FwfZddEGj/YwsjbVRxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797191786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=LHlKy9MRnDwix2g+ZPXu6OvFXqGeNVqRd+/dXZBg2A8=;
	b=kukyB2dnOWXlLzRQJ0q5VkD5qAX2Cu8828fww7l2M+bVg/Nm1GJEz9BAtpNPpMekNVUs
	 29qDaJ5IkRXY8ratIVgZ7mQYGA+fHtnl95roGN1jspoJhEQBvW7Vu0/8FM6Dqiq+qGKyH
	 VCYrJmpV/FhDMzd+9/2WkfO9l12i4iG6+TcWS7uCOIr4KimZ19oqSLF09jrw0ZqqTtMUz
	 FEU6Gx8WFh7WoCYFCUeJRMO4FcCLIincha97PlPahso8CWG/m6JZ/4L3tc18cT3VbH3CM
	 BPZkYUXQhSJ64msbuiUfxXz2Irj8WSidYYbqspJtsH/R/eGKN1HhNWTN/YonQxodurQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dy2eGkHi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB65606A31D
	for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 19:56:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEB65606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dy2eGkHi
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-9906a5410f5so2247944241.0
        for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 11:56:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797191784; cv=none;
        d=google.com; s=arc-20260327;
        b=r1MeZLjMRkkXqFs7+he3P6xYtLs9P8oHATu3JakO8d8ljabmtFNCSTkiVNONqYX8B7
         fbFgdHlTU2MYbzyPksdE+5IS/yeBPEkWjhqJk/E1dg1AHtqPgOXtiPEG9y2YFQdLAJp8
         4smLmTnBhFprUU367538E8smCalMf0cI1QD+9rL+Uvd87QMRYSE9GzLs+a95l80TygJV
         EdawMO75yQw/QU0iXNO/8yjlm3RXy6WIj3KG+0ubQTWjTfShqBPGV2QE77wydHuhdjft
         gKZprRgHm9x8rg9qpglwBUZDyTCWTc6GM0MBkdBU0hgMNEwQrHBQcSrSarEfJs75TzBE
         aB+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=LHlKy9MRnDwix2g+ZPXu6OvFXqGeNVqRd+/dXZBg2A8=;
        fh=Tw/Ui3v8fgB+bB4ILo5fH92iv5WU37n/yqrAskPegdE=;
        b=IleL/sJ9iyummVEKLmoUCVSPHmkOICTH001I3GC6el331mgFMNDRgirYSpRyjKGyPb
         qMYaXG4WOhjZym6egJ8u112lAdzcuiu8aR/Eixxd+XYHikuwxuWEAv6DFTB26tVpwEph
         2VHb6BqC318jyqmM86WJr9heaGyuPfIDV9WIE86xRP4PB66UAxVjMsACnP28u1DOZFiP
         GKpLkh6Pft4hVFwWWSa5R4CoUa4UsKjf/hL9h1LVzqd3yuZu523/iadlYrwyeoVPUMwx
         FnL4uo7JzrVLf1dYBBpVv9y+VOzCgbN8Q/0idE91yiWLZhp3bBh9pa+WThNQ60e1MpRu
         yErg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797191784; x=1797796584; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LHlKy9MRnDwix2g+ZPXu6OvFXqGeNVqRd+/dXZBg2A8=;
        b=dy2eGkHiVL4sumk1cgcIgrFF5mk6zIYH1yMwrTramf9lQZ60HM2f2F7hnMslMAvMf2
         44IgObJ6ZZTSEdvopOYthMsTh1ABdSnwsHtyvssxLc7io0Zq4GYFxIEUHYT9mDl2T1Bl
         jwJoUUjUf8Qtg4IAPMt0txLugNNV3lgC2nyRbkBzyGRrY3qDo3xwvkYOfrr9tu/rcJVP
         ZGpzeqY4iNj5VLOjTVyTmvp3Q0HJbW7/aDhAN9VYXIjaLR2HtC/jh425qbPffmKRyrw2
         O6U5YhDeNwNV2jJgX0JQeEP7ewkXc9xk28UDBoVENNZA8xp/X45lg7qpN+aGpzTpg6Aa
         RN5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797191784; x=1797796584;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LHlKy9MRnDwix2g+ZPXu6OvFXqGeNVqRd+/dXZBg2A8=;
        b=1dGPFFX9l20TrdoJMeJ11G+kzHhxkpNbDi4CxT/9tKsceJaMMriKefrAm6QiAXsXs3
         OMUbd0w2GWV+bDzjj6Zv62MTv5qL1mifQpR1S2zCpdQmLkHxGN/pNAF1jtaDap6N0jVZ
         HcQArRg0T2cxuQhRF6k0ZPz2j8soiG1IPlwrqh6qxUvz0VY9KdMFV4lZldLz8gri7eg7
         yvPGxnmB3raeHJM6yWS7zjBhRRbGqqCkrOiPvxvbjuQtSuSMn0uK6myHOiuRxNafcfGs
         71RL+81pkckxXY/V7RfjraB4LrOnYsb5ePwrgB+GvKxAnq+8RDS7HBN/TY1hZJ0xZfVw
         veeg==
X-Gm-Message-State: AB4q+uHg+96JDdSij6Vn/ielp4bC+D2c8qJCsATtRy5htWJHZKkhHUQ5
	tVvqFYsbg5gvBCfgR8onfcZaJnpkCOJtP8548aW0VIByDvm60pkdajYWuaj1Crw2PzpJMolHdFD
	NkxTw+EX+4uc/CotqO1EnHUqBYtcSy4KI+7Sz
X-Gm-Gg: AZFdTZeb2hSEH3TcgtXdSOhB7IQm5Wqlbo8zLsMKaVVWpzaHb6KZGJldRy/FPRflxM/
	rPY3WKHfI1Sr5Dz+I0Lu4SI+WHE7jGAzMlGZoJ5ef089gxLMAZ5k8aNKjqpVdJQMSEOU3t/VhST
	yDVuRQyal78X3+KIy6VpakXgRzbt3H5UlD/n84PmrNHFzQ8s3fOY77L/h+jfPiT1Q/LOOdnlFKS
	o1RP75ulbqfxq038mHK+doCWU/Taa84zEjFDERDcsYC9Um0x7tD1zP7IdPqf8YYJPEQvbM3HdQj
	wKeOnvEtMgZgEkl6ndBqjDz8sR1Dhnc9Pkjn+qiAPb9jDpqURANOKYF31oLUw6Jr88glExEF3UO
	m0R8S+Ui2/TefsIFYARdNv0/bRd1xvUzIdcFIrak2ooV32B89Yp81NgGfK6FrTpOx1kdWsRFEz9
	7eCmZlUzUaYexaezFLrQghdqwwas7DYCuLqfh8kpC7f7MAjNAldAggllxjmbv0CU+hxcTmhECy/
	w==
X-Received: by 2002:a05:6102:548e:b0:7da:daa1:4725 with SMTP id
 ada2fe7eead31-7db86d05bd3mr2179914137.6.1797191784604; Sun, 13 Dec 2026
 11:56:24 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: David <volcmen@gmail.com>
Date: Sun, 13 Dec 2026 21:56:13 +0200
X-Gm-Features: Aa3M54pzTpt0JmG2MU8-QMoWBNV1dUfTrSdUkhYIy62mXas_GAG4pM65UIcrz4c
Message-ID: <CAP_gZf+kkertt0D31hmBnp-G1AZBD273JTKPvLyLgpT=XDNmqQ@mail.gmail.com>
Subject: [RFC] Bluetooth: AX210 stalls with four ACL packets outstanding
To: linux-bluetooth@vger.kernel.org
Cc: Marcel Holtmann <marcel@holtmann.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi,

Would reserving one of four ACL transmit credits for a second BR/EDR
link be worth testing on the Intel AX210? I'd appreciate feedback on
the scheduling policy and how to distinguish a blocked host queue
from a controller-wide stall.

During simultaneous audio playback on Bose QC45 headphones and use of
a Magic Trackpad, audio sometimes lags and the trackpad stops responding.
Both devices can then disconnect. The failure is intermittent.

The adapter is an Intel AX210 (USB 8087:0032) reporting four BR/EDR ACL
packet buffers. Two observations from the same machine may be relevant.

* In an earlier 90-second capture, 3441 ACL packets went to the headset
  and 3437 completions were matched. Four packets were outstanding at
  the end, the oldest for 16.695 seconds. The trackpad had four outbound
  packets, all matched, and 829 incoming packets. The capture cannot
  show whether a trackpad control request was waiting in the host queue.

* In a later incident on Arch Linux 7.3.7-zen1-1-zen, BlueZ 5.88 and
  PipeWire 1.6.12, a trackpad HIDP GET_REPORT timeout preceded audio
  completion warnings by about two seconds. The audio transport failed
  about 24 seconds after the HID timeout. No HCI hardware error or USB
  reset was logged in this window. Firmware was intel/ibt-0041-0041.sfi,
  version 75-39.26. There was no packet capture at this onset.

A separate KVM experiment used two synthetic Classic connections with
the Zen Bluetooth core. The audio queue was backlogged, its completions
withheld, and a lower-priority control packet arrived later. With four
credits in use, the control packet stayed queued. A local experiment
limited each peer to three outstanding packets while two links existed.
The control packet and 16 subsequent requests could then be submitted
when only the control peer returned completions.

The experiment is opt-in and limits the burst before a single peer
can take the fourth credit. If one credit remains after the ACL TX
timeout, the next scheduling pass may use it. That can restart the
timeout and delay recovery. The cap may also reduce audio throughput.
The guest test cannot tell us whether the real AX210 can still serve
the second link during a stall.

The Zen maintainers suggested asking here before considering a backport.
The experimental code and guest results are in the Zen PR [1]. A related
AX200 report [2] describes similar symptoms. I don't know whether the
two controllers share a root cause.

1. Which host queue and HCI events would you trace together to tell
   whether a second link could make progress during the stall?
2. Is there an existing Intel firmware issue or test case to check?
3. Would you be interested in an RFC patch for the credit reservation
   experiment? How should it interact with the zero-credit timeout?

[1] https://github.com/zen-kernel/zen-kernel/pull/429
[2] https://github.com/bluez/bluez/issues/2742

OpenAI Codex helped analyze the observations, construct the guest test
and draft this request for feedback.

Thanks,
David
