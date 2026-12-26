Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798275786;
	b=fY4WGQikn8Ma75+aAbBDCxVuJWxOH8tqGV/lvD/cNC8Jch36vBx569G+0jz4R+jhRIiQ
	 +yxcZL0kyMIPqDveq7WAuZ5uCrklISTsCpRDWPB66h39MHk6YD5ljP/A7G78HZqMyAycx
	 R6bAM/1tc5AndEMVq0mSrAf/td/SJy9PY4xDHSy45S75wwkHxcJkw/68tqdzUeRon1qmI
	 HtL2P41pdeo7byhfLQYlB5r/cqP/cTBP8hnHExwmmNn10BeocSwOYD28cKs/DZWZZoo2l
	 Xgkm9++jKoSA3uIsDp6HQUjRmAD1NKEx4yfQfn76QgtyAqcgQRIkBejlT1aLR1FGdtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798275786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=P7aMqHaGrMU5QawIdt8GEcDp2drp6BM4L3Z/+LWjNsU=;
	b=lh4d83pR1fB0c3pxIb8IDbWlUudFxeUWwMpkckcY5pgEkCvLeZO7DFz47th1NlmkmOGR
	 lBHvk596KTlo5y97xC3yt5nHec4wJoeiXbuhmDFVmibYd0wRMSpFCVJwRDhp/k2IUmJ7P
	 lMv/D0PjVyhFCpM9WCRuK24rGXgfbkHzW456AAkQ1D+wivBs3M8TTN916Tmm5HHoqkEAn
	 Q6GQYwYeShHYaUYHx353/obNeP+4Et1yGxjFZOMSYF8ztqiTqoTIRj0lB8/RMxJUv99QO
	 /Irmv5rlNkF+5Rwc2wLiwSjRSs+VzRPO+50RzwLlz4DkLf91AjQxoMkqVlgMsF5I2yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aqRAxNfn;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0327606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 09:03:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0327606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aqRAxNfn
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so36557725e9.1
        for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 01:03:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798275784; x=1798880584; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P7aMqHaGrMU5QawIdt8GEcDp2drp6BM4L3Z/+LWjNsU=;
        b=aqRAxNfndwgv9Cw3RrJYEDz+GEapdNHXYJs2lL9EZpZ3/G7VKxxf6sZCTb/GOuHQCC
         OPxqNWo5kOym9jEeufAYIGyhKjRgbj9RTjDE7jzLLJVT2nQcPXYXYKB+NhmUEMGqjH/a
         QtoBUjDMuHIGADv44x/tx7xPTxf3gpaBqIW0J1hAs3wBLsWjzXfh8N6195uZj9uuqdY9
         pacTLawVjihN7Xda7NQFQLz1rpfd7GIkHCRlq6Dwn1wWkOmY5T/vxk6kZaHJ7bt1hKJc
         7M/O9hbD2t/a5II/Lnnrb31uKZgxWnx5EMX61n3i2vE9wbvno2uBTzXtQwafl8l4rZqh
         obpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798275784; x=1798880584;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P7aMqHaGrMU5QawIdt8GEcDp2drp6BM4L3Z/+LWjNsU=;
        b=JiSQboAe1qfgo0KjDRljPNvEPQ/S5EZ13pMQ9FeTtG1++U5BJf6kUYeShOTFphxkJ5
         EnaAhTT/qf/mmLmXt2w3ztkyWeD1Js7Y8zRaUMDMNbA82M9SKvIy62hUugH25b4K4vJc
         qIOdwp9RO0WCzGNko8cU1HbQYUkHjEFcskDcXphXgbJTrPMvDfdPWKfj9VX4SYhlRsc8
         noTuSXwevOo4KkGXe1bYmAcwdToGl2wa5BqbyRfw1tkn9t+9L8hJnXZLtkNTgPF9RnBQ
         OFKFQXTAyySOcK2U57TTnkq9TRm/ga37ahxMtYSz4Mfm+9PaJ20kAMJ4OLRb7ysQrEAU
         Arxw==
X-Gm-Message-State: AB4q+uGRdIyt+T2dSvPTp+Ye0n13fb6soEVhuw2YnR4Gix2BllLhq7Ca
	nulfqHptpiOm3TQahyoWV1SOoWDgmG44+vV/NQToTGNb+G/SPOzlpLPmvTJMldbC
X-Gm-Gg: AZFdTZc/UJ+yGDpv0vPQX7lHliolQNpyQRaSuRxOljy3SbMWS5cMESlIBmla5+LORwi
	4exgcR5E4qWsz90lBVJkIGRUZQ7f7Ad5jiAXWwMFNBkMQoAe/FNnVMYHqJ3n7ttlE+xHXgAp2V/
	EJOP8DtwpXqUOUx1sl90bXOWYmzY6S3fK5GVHEwy+kIsZnC2icmMUH9EhrYW2wG7l+xPPnXS5WF
	7SfjW3h+RINpHyRgGon7PS5el1W+KY/BQTxXdclXioC1Rp0I2XFW9mfaP27gkctxjnwokp5YsQm
	NbhFJAWaso9ti1XvLh1oclG4U57GFceBZ5LIz5yS3g6XLMdyIelPalF38pVwexU/HhTsR9WD4di
	83RmvdmrGJUXnWkNSXTVTEUkI4V8Au16SrPUACZ9wXYirXByEn1eOIVvKSUDKf0OAGUsYYHniAD
	oXa2xJ7BTnBdn3yJLRjUm1wgnDWHWPoQd5bk58ypcsf3EE9Q9wyPvCiO3efZFsovmiuxe2ojuvt
	JUSOm7VwIMe7nx3bXgmC/Lpy0f5KYJtXZKIWKt8yas7DuKZ1WFgjOScFYu3mdGvprz/Gole3ICm
	n8MC3exruMCUYLUtrcfrr5/FQ51Kae397NrtoOKymej+VYMKvIc=
X-Received: by 2002:a05:600c:e546:b0:4bd:8494:a60a with SMTP id 5b1f17b1804b1-4bdcf8b1a80mr159452325e9.23.1798275783675;
        Sat, 26 Dec 2026 01:03:03 -0800 (PST)
Received: from cachyos ([185.35.177.71])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm21589204f8f.35.2026.12.26.01.03.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:03:02 -0800 (PST)
From: Yoan Dimitrov <yoan.dimitrov@gmail.com>
To: Amir Abudubai <amirabudubai@gmail.com>
Cc: linux-bluetooth@vger.kernel.org,
	marcel@holtmann.org,
	luiz.dentz@gmail.com
Subject: Re: [PATCH v3] Bluetooth: l2cap: Create temporary hcon for inbound LE connections
Date: Sat, 26 Dec 2026 11:02:55 +0200
Message-ID: <20261226090255.30379-1-yoan.dimitrov@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20260806225237.51411-1-amirabudubai@gmail.com>
References: <20260806225237.51411-1-amirabudubai@gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Amir, Luiz,

On Thu, 6 Aug 2026 17:51:35 -0500, Amir Abudubai wrote:
> I limited it to only inbound LE connections. I think it can
> happen to any connection creation event in theory, so I started
> there. However when I tried testing it, no other connections
> came close.

I am hitting this race with the host as central, on every reconnect
of a BLE mouse:

  Adapter:  Realtek RTL8852BU, USB 13d3:3571, firmware 0x127cfd78
  Mouse:    Keychron M3 mini 4K (LE peripheral)
  Kernel:   7.3.9 and 7.4.0 (CachyOS), BlueZ 5.88

The mouse drops the link about every 30 seconds and reconnects. Over
two days of logs there were 317 connections. All 317 were preceded by
"ACL packet for unknown connection handle 16", and 313 of the 315
intervals between connections within a boot were about 30 seconds.
BlueZ reports the disconnect reason as Remote.

The 30 seconds matches the ATT transaction timeout, so I suspect the
dropped packet is the mouse's MTU request. I have not confirmed that
with btmon.

From reading v3, I don't think it would help here, for two reasons:

- It only creates the temporary hcon when HCI_LE_ADV is set, and only
  adopts it for HCI_ROLE_SLAVE. My host is not advertising and is the
  central.

- HCI_EARLY_ACL_TIMEOUT is 4 ms. In the one connection I have measured,
  the handle became known 12 ms after the ACL packet arrived.

I have not tested v2 or v3. What I did test is an out-of-tree btusb
patch by Caio Barbieri, which I adapted to build on 7.4. It holds ACL
data for an unknown handle for up to 50 ms:

  https://github.com/caiolombello/btusb-early-acl-fix

With it, the first connection logged:

  Bluetooth: hci0: Delivered early ACL for handle 16 after 12 ms

and the mouse then stayed connected for at least 10 minutes, where it
previously dropped every 30 seconds. That project's README reports
gaps of 4 to 12 ms on another RTL8852BU with a Keychron M6.

Is there a plan for a v4? If so, could it cover the central role and
use a longer timeout? I can test patches on this hardware and provide
btmon traces.

I used an AI assistant (Claude) to diagnose this, adapt the patch and
draft this email.

Thanks,
Yoan
