Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948390;
	b=xPEv+NcDPZww6PdyLaeyyM5itXELLh8qosq3UWTK5B0ehrRJkJUTuCGNP6Qwy2z38y3s
	 zHpPSFLt0Q1k0Eo+SDlJ+REHjby5sllHrPHtPipolJixvNDRR47wPnpSMjtAK0na7WUOr
	 yP4aFzYz06DFMYWlkesOkXkaq58eYiFfgqkxZSU8QC6M/3DRUQkRpbH8+AeXYiHPiUJkQ
	 XIJNInKY1bgM4doaZlHqeljqOCsEcHFIJi7oSgnWbxSlKa5U3Dh6S7TVmtC/yxDA8v+4u
	 mCCwhgx3S+ehHbFL1fQI8j9pgd8UPpaF8qsItRg45wqWIUmR6zP4DFzieWAhm6fMjYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:Cc:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LBrSKqS9q2egjqkdPNoWjvxJ/e5JIoNuWFFbrpistU4=;
	b=P0zlTMT5VAhjqR15TlGkTj0sW45sPGQAvKkLQzt1eKE5iPPKoCcg9Q/qYeENm8lx3E5z
	 x0zkpxhJJa7aMMtyLJIZ01SpcNDaDu7OhiNODkZf1lYM/lyFkRMhwbp51cF3xZDOGFf+Y
	 Gmxk7p/x+3BF9ADDHS32S0yXM8c/ua2a7wPjWkygtC/mzlVFjD7/nSwX+M0jUYJMYffQp
	 IUpBH++4a+Cnwf3CtsHI3gCmpdNo6yUroO6JQHDBhGr9KQRDQFUsMJFONBUeoQLIVHtdz
	 v/GnBwjPuEBd+au+kUMYNBiGveNHqvLDf05Ls8zxD6sEWc8hSCoIyzoOajYguz3GXxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0unkiyar;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2315F606A31A
	for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 14:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2315F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0unkiyar
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c3a4128725so461822e87.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 06:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797948388; x=1798553188; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:cc
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LBrSKqS9q2egjqkdPNoWjvxJ/e5JIoNuWFFbrpistU4=;
        b=0unkiyar0yvpI69jFzQpVcwQe693S8JnN8Q97P38RTWilAj1Op5HjXxhHrwealxxHf
         p94Qza+/k6pJvuSdjTgstiMNx+AqgYHmQSmt4KLkMHlQ1D7IFtid/k52ZEY+0cH/OfWr
         TvCaOcQbehmHlWxvAqa/6YnY8GFTmAuElWGNsmjRzKTVcrB86Y2hF2OJKCcw1XmIquCa
         4eVMT4OkRLAsJ9Vp1TUeUuOtbHslzZBk6DjXAFpLaGchCJvkw5zAiTAtgVqV1HzoVUx9
         psZZI820wwpsbyfVyFrJIfO84YlwGmuMB8CuHR+Y5O2NfYx0JvsXJqxrBZb/tAhy1JEM
         Y51Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797948388; x=1798553188;
        h=content-transfer-encoding:content-type:in-reply-to:from:cc
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LBrSKqS9q2egjqkdPNoWjvxJ/e5JIoNuWFFbrpistU4=;
        b=M8lySV90kyNBvwZmPLV1OB5phF+jNjJU9Qrecg8bmzg6PZrVT1QMbdaEzcTqAanrEo
         wm2mRgnqeFgHzlaJ/1fFIK2kuUyOGu/AHd2EdeGttA11Uu+KhikKRQ5D2/LK3/C2keuZ
         Ocy9BnLnGeGvAMxpqnYOF4vwJuvtq5i/7ViUbKDPB+QHAh+4dTg/K66ShGo815l12X0N
         njMIIfQrTdS4o8dhwGSdhhrGNX/3IUaZcF7ScRmrTFgcwmcsjkve6pC8cCbtaQxA5JeL
         HfKMfFCpWsdbo6bYNepn8ldlEVXfU0TiJSa7WnTqHUikuWPohAl4SYHJJyquM14mkMqQ
         t9WA==
X-Forwarded-Encrypted: i=1; AL+hErF4zxjfdVLC8tj2dgK36tVMnygctCPKotJ3lqOmLzkYHcE8fTiWkFpenkXYOcAGE1CNKSaxUR8cdoJEfKhwKT8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGY3PmSriQ64TgQr1cZQdL4/ZsyXZ050Cc8oD3grHlYpf+WDRgH
	62HhtojhtCO7SlAtQfVcRCKELwxyur2o391QIIQIbz9rq/W3yla6vQqc
X-Gm-Gg: AZFdTZdhWUWS5Y+EPYsmScYa1Q5Op22ZYXYNnZCr17sbzC3Qf3JOaCZ1Z9LWNOmf9V8
	57oE9s8wioS6KaFS0khCY9jWtg5zEphK7C53PpmKZlDRnzQI/znJ3VPdERVOYjPf7nXp/J8+yuL
	tr+5fpHk87NGYRrOKoYggK/4uVM1PcqZBKCwupxiqS7nQglSkV+lPAcUV+pvKTD3w+SxYDkF5E+
	6Q/drElOnSVxw4iApLe7/tCaQtJI3PmVxOtqsMM0Q091exZALVf4xnW3FrikH0F3URDi1AjsOgI
	VdH6edvYkznIooXODki565b0S0AfPRcdMDDYcxQNY1qU8sOp9VXeaPFSMSE9zw2Czo8RqQUSvrs
	NNBvz+DUSUeNGsS3Ryeanhh94y+NtRQhdjhnJsqJbqfT6u1cn5SReN9RCOaZ/93SBMd2MSQ1xV3
	PMNvqdN0yhYX0gBpktzbZT5jc8qf9G3szylvo73XuoWjtIkOoxKShIbsjIVU0J1N2IhJxSrT62V
	3KfA9JX0i1Wiyyt2oCtR+eJOZsggYUHCBAYGWXiH/yo9vt2WoepwpQ08gaKN0TwmroAsbKO8vxb
	Jh71FUp1+UCvIJYy4as/aVYE++DDGMsuqudgVsDmtO0egCq4Xahg2OAiLwpg92hBwnpdu2IjTFi
	o18O9PNmRO+KzqAtuKuzvSAcnGrcSoVhlK54wHKYX+Jmo
X-Received: by 2002:ac2:4bce:0:b0:5c3:aa1a:5200 with SMTP id 2adb3069b0e04-5c5a3d09ff7mr591327e87.30.1797948388001;
        Tue, 22 Dec 2026 06:06:28 -0800 (PST)
Received: from [192.168.5.5] (95.56.156.142.dynamic.telecom.kz. [95.56.156.142])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c591da08d2sm1220613e87.19.2026.12.22.06.06.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 06:06:27 -0800 (PST)
Message-ID: <92b2a5f3-508b-4f31-835a-3bcba8865743@gmail.com>
Date: Tue, 22 Dec 2026 19:06:25 +0500
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Incoming BR/EDR ACL links never get EDR packet types; A2DP
 stutters (MediaTek MT7922 0e8d:e025)
To: Sandeep Datta <datta.sandeep@gmail.com>, linux-bluetooth@vger.kernel.org
References: <CABMMkDOX1Q92yq98+Jhr9D+VgrC128bcY13cvA-KhC5r6x5ZNA@mail.gmail.com>
Content-Language: en-US
Cc: chris.lu@mediatek.com, linux-mediatek@lists.infradead.org
From: Alexey Zagorodnikov <xglooom@gmail.com>
In-Reply-To: <CABMMkDOX1Q92yq98+Jhr9D+VgrC128bcY13cvA-KhC5r6x5ZNA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi,

I can reproduce this on an MT7925, including with the latest firmware in
linux-firmware.

Note: an AI assistant (Claude) did the HCI analysis and helped write this
mail. The numbers are from my hardware, and I confirmed the result by ear.

Setup:
   Laptop:     HP ZBook Ultra G1a
   Controller: MediaTek MT7925, USB 0e8d:8c38 (btusb/btmtk)
   Kernel:     7.3.9 (Manjaro)
   Userspace:  BlueZ 5.88, PipeWire 1.6.12, WirePlumber 0.5.21
   Remote:     soundcore V20i earbuds, A2DP AAC 48 kHz stereo

 > Incoming link (remote-initiated, bad)

Same here: Connect Request, Accept Connection Request (role: central),
Role Change, Connect Complete, Max Slots Change (5), and no Connection
Packet Type Changed event. On an outgoing link the event arrives about
25 ms after Connect Complete, with packet type 0xee1c.

I played the same 8 s test signal in each case. It needs about 375 AAC
packets. Latency is from ACL TX to Number of Completed Packets:

   link      firmware        packet type cmd   packets  median p95
   incoming  20261016233221  none                  152  444 ms  475 ms
   outgoing  20261016233221  at creation           376  5.6 ms   13 ms
   incoming  20261016233221  sent on live link     377   54 ms  113 ms
   incoming  20261126113256  none                  152  448 ms  478 ms
   incoming  20261126113256  ~0.5 s after connect  377  5.8 ms   13 ms

The command is Change Connection Packet Type with 0xcc18, as in your
test. Each time, the controller answered with status success and 0xee1c,
and the audio recovered without a reconnect. In the 54 ms case the AFH
map was down to 20-38 channels, which may explain the higher latency.

 > 2. If the former, would dropping the hci_ver < 2.0 condition (always
 > sending Change Connection Packet Type with conn->pkt_type for incoming
 > ACL links) be acceptable?

I see the same condition in hci_conn_complete_evt() in current mainline.
As a workaround I run a small userspace service that sends the command
about 0.5 s after an incoming connection. That fixes it here.

On 11/23/26 21:33, Sandeep Datta wrote:
> Hi,
>
> Note: this report was written with an AI assistant (Claude), which also did
> the btmon analysis. I ran the tests on my hardware and confirmed the results
> (the manual packet-type change fixed the stutter), but please treat the
> kernel-code statement below as unverified.
>
> A2DP to a neckband headset stutters badly when the headset opens the ACL
> link (its normal auto-connect at power-on), and is perfect when the host
> opens the link. The difference is the packet types the link may use.
>
> Setup
>    Kernel 7.0.0-43-generic (Ubuntu), BlueZ 5.72,
>    PipeWire 1.0.5 / WirePlumber 0.4.17
>    Controller: MediaTek 0e8d:e025 (btusb, btmtk), BT 5.x
>    Remote: "Harmonics Z7" neckband earbuds; LMP features include
>            EDR ACL 2 Mbps,
>            3- and 5-slot EDR ACL; no 3 Mbps
>    A2DP SBC 48 kHz joint stereo, bitpool 2..38, identical in both cases
>
> Outgoing link (host-initiated, good)
>    < HCI Command: Create Connection (0x01|0x0005)
>            Packet type: 0xcc18   (DM1 DH1 DM3 DH3 DM5 DH5, EDR not excluded)
>    > HCI Event: Connect Complete (0x03)  Status: Success
>    > HCI Event: Max Slots Change (0x1b)  Max slots: 5
>    > HCI Event: Connection Packet Type Changed (0x1d)
>            Status: Success   Packet type: 0xee1c
>            (2-DH1/3/5 allowed, 3-DH* not, BR DM/DH 1/3/5 allowed)
>
> Incoming link (remote-initiated, bad)
>    > HCI Event: Connect Request (0x04)
>    < HCI Command: Accept Connection Request (0x01|0x0009)  Role: Central
>    > HCI Event: Role Change (0x12)  Role: Central
>    > HCI Event: Connect Complete (0x03)  Status: Success
>    > HCI Event: Max Slots Change (0x1b)  Max slots: 5
>    (no Change Connection Packet Type from the host, no 0x1d event)
>
> A2DP media on each link, same stream, from btmon's Number of Completed
> Packets latency and the TX timestamps of the media channel:
>
>                                  incoming link      outgoing link
>    TX completion latency median  385 ms             14 ms
>                          p95     677 ms             47 ms
>                          max     912 ms             75 ms
>    media packets/s               ~19 (gaps <=480ms)  ~54 (steady ~19 ms)
>
> Test: on a stuttering incoming link, sending by hand
>
>    hcitool cmd 0x01 0x000f <handle lo> <handle hi> 0x18 0xcc
>
> (Change Connection Packet Type, same 0xcc18 mask the kernel uses for
> outgoing connections) returns Command Status success and a 0x1d event with
> 0xee1c, and the stutter stops immediately with no reconnect. Doing this on
> every incoming ACL Connection Complete (small userspace daemon on a raw HCI
> socket) fixes the problem completely.
>
> As far as I can tell, hci_conn_complete_evt() only sends Change Connection
> Packet Type for incoming links when hdev->hci_ver < BLUETOOTH_VER_2_0, so on
> modern controllers incoming links are left with whatever packet types the
> controller picks by default, and this controller apparently doesn't enable
> EDR there.
>
> Questions:
>    1. Is the host expected to set packet types on incoming links, or should
>       the controller allow all supported types by default (i.e. is this a
>       MediaTek firmware issue)?
>    2. If the former, would dropping the hci_ver < 2.0 condition (always
>       sending Change Connection Packet Type with conn->pkt_type for incoming
>       ACL links) be acceptable? I can test a patch on this hardware.
>
> I have a full btsnoop capture of both cases and can share the relevant parts
> (link keys redacted) on request.
>
> Thanks
> Sandeep Datta
