Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797681362;
	b=5RWx1ZeMNa/1NDYxTNdLHWtMmd0x6WFeeF1o1y+v1bulATWAWp6Hzmtp4ETdWfEdM4jX
	 469u/HuGDxVyIinxyeE70FJTTkrqd6zz9q0HHWQTDY6RfbyMuMG1AEpAV+pJPJXwEgqz0
	 UZKynuKdTNikwUqHomZch5M9487ZRAIRTJViVkCjRadO3DGtRsfLwnnlEyXbACD/+fGtg
	 VGrZkz/ZUJVAE6oivxVw9a5T0DRt68+AIGHTpnky2Erhq7tU5FqZvbzJQVRPcskbnqdGY
	 KbfeB1Kqnjr8lPOxW0aTj6iKAqp7y7FRHtjzuB7z0FRQxJo0GOx7oH6Afmu3agwaB8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797681362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=f/r7nfmTn7dIwD754JUdbMl0Wsh7a5QTEPSUFhxRNuk=;
	b=0W7RS5ChD/NgrTLPTXDFXilQXmdPDv+C6xZI+NOruFrtB5ZBibAXRj4Yvc8TegC88im1
	 X+WqEsBiZ0cnKqY5bIyx0Ld8uxm1pvGVrYmjIKEIPAM7OiTlEIznA7C0AOp7q03SYgqDn
	 13mL+FXDrJVAoDSguIPk7r9cbVqtz/+EDQl/R0h+k4sRgXHymTqp8wtB1lb5GvgFsnTZ1
	 40j5sf2GZFtDja9htBQHbWRJBGOCzbHbDyv2SdxP7QXHgyftU0Tc+D2lkOf4xOLyjgAkr
	 +HXuG1uCvfNPR9JAVVroRJXAj9RRiZxKtl9rvai+COz7P1P1IYBD8M9eLoQlqZZKYmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GUeDG/UA";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BBE3606A32F
	for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 11:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BBE3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GUeDG/UA
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ec2361c706so1676865f8f.3
        for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 03:56:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797681361; x=1798286161; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=f/r7nfmTn7dIwD754JUdbMl0Wsh7a5QTEPSUFhxRNuk=;
        b=GUeDG/UAfQi26zwH0eGNs/NcqQDXcqPCyXY1uaUTWXTeeENchGBdSFsBD9cVTEf5qB
         U08U9CqKyrkJ/d8ECZjsuu26JWJ7RqN3x/UpUyNkwwgt8tANWiKikiQt5txOmmbkAUJH
         JbcZtTL7PbduBbAPRUr+e92PQFAPTt8/X/xNleSZHIhEjqBf0EElah8UEnke4y31VwsV
         hhd4JQGmQdTU5yaoPQ0oIA5v+39rrvNGEwS8anuL0Jg1XbbzoA+kbQMr0t4LBvet1K31
         //euY72l7JuiPjNZiy418gqLNpXrUnBaYDMCtvwMJpXoMpUqzNysJmCH5gk7HxW2AbBD
         uegQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797681361; x=1798286161;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f/r7nfmTn7dIwD754JUdbMl0Wsh7a5QTEPSUFhxRNuk=;
        b=ngDdFn/BgMDSpjEyqJBeKmdn/mHOhA9pQBktsEOlZ8eMTEiZDivbQKKDgeg4UZ5rgg
         Jnx0Lq9C1oV7sPhuJ7BKPKoFPU3xTRmb0nOIJZ1nDTSKkUWGW00OA7Pdfpkw0jH30UdT
         D1Pk0VsY6b3zwOVYPCS4cdQCQaoW+kcJK86m3OIW19YzxhB2VBBFtiKQ/Ms0tPTObQtP
         mAFBRzXI2A3opYd0bmttV0gv25WoDvKwPgIKbzqg1RE6xqbQAJBHml5BwdOYm005Jpvk
         yE2n4S2ivlZDOtrhEPBCRx8FzT/BgUa8sjrgY7FfR2VMCdJwkfYgINmz5CFR5Vuwya0A
         pPlg==
X-Forwarded-Encrypted: i=1; AL+hErG2pxZstamj6xnu3Do+G32C30cp0ZNMP/zgyTfze61CcUkznlJFgQNbbwJ3t/h1/zCYV2e76WtwgKA5o8ahhak=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDkPcWLLufDPCrTDNgJQsHELTRMKHw0/qVdxtAgnQEdDCrHPWX
	jD436JOk/sIG63ZMejlADa/35Xpe8f+gos980E5OUfakjYHU+sN8BoDP
X-Gm-Gg: AZFdTZcnCL1qTEpCA+7hrNv4cyp0tnkLzFXzEW25FLMV6AgZDE44u2yIZaLSGnSR3EF
	G/I06qAMas6UK9SnMToRF83aK08y/WdwfDo5xHvzFhv9RK/rfR4ZFwubQi59FaHmbChcgcAVUlQ
	JVqePqz72tf7rFFUWHg0bfxn+REk2d26aZ12MDl6hn/yPQThZdOO3XntvyiHlRibhJJDh6GZJGz
	fDV1ZCaqQI3ppnLcS50SfPTxXpaiE0WTnnKoBiFZfKwO0dLX6kH0b0J/KDCx0rwywnpb8qaasoo
	6m3VoWHf7IdJbUWwyJO9m+J4jmrCXbz2WOjef1X+scKp7IENjbuKpZ2XJx7E+5fHlbThPLbqIWU
	RzPhpxg9DhFVg+T9Aj1J/PwmPIurmt/z1AXjQWHSI658A4DWmKnACVSZjqtlSLtbz321KE/GaGb
	xMqCY0gJjgkWEit9KTM0foFln21zFRSa1of5KxL9WBfuZ+3+IHZcjeLWi0xUGkXVJrZeNdY7v9K
	EiNIQgHXBVCtrad0Keec1R8a5hocPG6sznxpMuSxwJ2MTCIb+TgZX6/5OLW5cwgeJi6RJWbzCdW
	1mX/4ah86bpvGihgMuEhf1M/Z7Es6QPfBQGbwNANGI3vmFJ5nRAsJR4p9LWFo46A1qaGV6HyqzT
	hD6JiVMC/kQKejo2WX7Vr9Fe9DjkSwogAU0mbidwjqb+c
X-Received: by 2002:adf:ed87:0:b0:4ef:21d8:f24c with SMTP id ffacd0b85a97d-4ef21d8f42bmr1475181f8f.32.1797681360562;
        Sat, 19 Dec 2026 03:56:00 -0800 (PST)
Received: from ?IPv6:2a07:7e87:399d:0:3f95:6cc9:d6ee:70ab? ([2a07:7e87:399d:0:3f95:6cc9:d6ee:70ab])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1ccee78sm3424656f8f.48.2026.12.19.03.55.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:56:00 -0800 (PST)
Message-ID: <6b217b3eabf3f2f15a00d9d0bd570cdcf1caf926.camel@gmail.com>
Subject: Re: [RFC PATCH v2 0/2] Live LE interval requests and MT7922 PHY
 selection
From: Andrea Mastellone <artu72@gmail.com>
To: Kyle Pepper <cochcoder@proton.me>, linux-bluetooth@vger.kernel.org
Cc: luiz.dentz@gmail.com, marcel@holtmann.org
Date: Sat, 19 Dec 2026 12:55:59 +0100
In-Reply-To: <20261219081013.669804-1-cochcoder@proton.me>
References: <20261219060120.116861-1-cochcoder@proton.me>
	 <20261219081013.669804-1-cochcoder@proton.me>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (3.62.2-1.fc45) 
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, 2026-12-19 at 08:10 +0000, Kyle Pepper wrote:
> Two changes for review. The first gives BlueZ a way to request the
> streaming interval without storing a short timeout for the next ACL.
> The second tries early PHY selection on eligible MT7922 central
> links,
> where ATT and CoC share the same PHY. The opcode is provisional.
>=20
> In one MT7922 trial with two Nucleus 8 processors, both LE Set PHY
> commands completed at 2M in both directions before the first CoCs
> opened. Both active links reached 20 ms with latency 5 and a six-
> second
> supervision timeout. Brief startup crackle remained, and the PipeWire
> log recorded staged-packet expiries later in the run. There was no
> matched control. AX210, 1M-only peers and non-ASHA MT7922 peripherals
> still need comparative hardware testing.

Hi Kyle,

I ran patch 1/2 with BlueZ RFC v4 on the AX210, with my two
processors: a Nucleus 7, which has no 2M PHY, and a Nucleus 8.

Setup: Fedora 45, kernel 7.3.9 with bluetooth.ko rebuilt with the
ident 0 fix, a module parameter of mine that puts a 3.75 ms CE length
in LE Connection Update, and your patch 1/2, which applied cleanly
(2/2 not applied, no MediaTek here). BlueZ 5.88 and PipeWire 1.6.12,
both with the ASHA code from master backported. Each run had two
power cycles, with the stream starting 5 s and 75 s after the
connection, then two streams in which I dropped one side with HCI
Disconnect after 10 s.

- b0: old module, old BlueZ
- b1: patch 1/2, old BlueZ
- b2: patch 1/2, BlueZ v4
- b3: as b2, with my helper daemon no longer touching the update

In b2 the helper still replaced the update at Acquire with its own
20 ms/latency 10/1 s, so b3 is the clean run.

Results:

- b1 behaved like b0.
- Every Update LE Connection Interval request completed with success,
  after discovery and at Acquire, on both devices. The kernel sent LE
  Connection Update at 20 ms with the link's latency 5 and 6 s
  timeout. There was no Load Connection Parameters, and every later
  connection was created with 6 s, so the 1 s timeout no longer
  carries over.
- N7: the LE Set PHY at Acquire completes and the link stays on 1M.
  No problems on that side. The N8 runs on 2M.
- Both devices undo the request after discovery within about a second
  (they ask for 30 ms/latency 5 when idle). Harmless, but on these
  devices only the request at Acquire has an effect.
- Streaming at 20 ms/latency 5/6 s (b3): both sides fine and starts
  clean by ear. Packet losses were within the usual variation between
  runs here.

One side effect, which the devices cause but the series makes
visible: after a drop, the lost side comes back in about 8 s instead
of 1.5 to 2 s. When the link goes down during a stream or a few
seconds after one, the device accepts the first reconnection and then
abandons it. Connection Complete and LE Read Remote Used Features
succeed, the host sends LE Start Encryption, and 0.3 to 0.6 s after
the connection the device is advertising again. The host keeps
waiting until the supervision timeout ends it with an Encryption
Change carrying Connection Timeout; the second attempt is encrypted
within about 0.3 s. This happened in all 12 reconnections after a
stream in b1 to b3, on both devices. Reconnections after an idle
period were fine. With the 1 s timeout stored at Acquire (b1) each
failed attempt cost 1.2 s, with 6 s (b2, b3) 6.2 s. So the stored 1 s
timeout, which hurts near the edge of range, was also making this
recovery fast.

I have no fix to suggest. The host does see the peer advertising
while its connection is still waiting for encryption; I don't know
whether acting on that would be acceptable.

Not covered: with 6 s also during a stream, a real loss of one side
(out of range, flat battery) is noticed after 6 s instead of 1 s. My
drops use HCI Disconnect, so they don't test that.

Unrelated to the series: in one power cycle the host disconnected
the N7 12 ms after LE Start Encryption, right after the Command
Complete of an unrelated command. It may be the cmd_sync race from my
report; I have not traced it. It reconnected within 0.5 s.

I can share the captures if they help.

Thanks,

Andrea
