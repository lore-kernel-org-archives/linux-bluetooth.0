Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524342;
	b=hggv2Vol14to4GjG3eEsLikGQoLwDSYb3u7VfeX7vXkRK25roSlVf99mVrHfPOmlPlxt
	 uSIL6VU5Xyb7OfLhAe+yeBP+66Uv7o42wEnjn0+HiNLfq90fvayHancclG5qQjjuiJJ6f
	 98PK9CMyZiLGnVeFAkuvfZjg5mA0QQBHRxxivGXL/jsiiiruNW3PBq54t27Nn9ueVZa1G
	 nrYMuIac5NoxceGvzfg5qD5ncaX9+RWA9sd2iUqd1YCseOwzTs1ipJa0Y0T1GTxLHpPsh
	 HNIEP0gc2rE+cFXxpCZbsgnhQoR+WstjNyuRrGXk1+ZtBqU7da/N+zU6F1uLdnmmpWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XZcSe9p7hXPtKtsTqEmo9q1SAx8MrqqZFBL83DhgVy4=;
	b=rJ+Lmho2DtGUXYtichnR8xYDWGK5csE5JoKafQjhRfp3QTwvfDghMSzwycgOuBuFXLCx
	 4nMQO6apMwywJmGGxwA+pTR96J7NuhHoyeRqmHzla463IsE221EzdgWGRkR2dVS2DawWJ
	 DUoEM0rJrN3UdpAR86V3ZmmZjDDdvs9fbN3Mo+i5ztl7HgrGk4v92lSz8Ce4k2dO0vinU
	 d5I9tQVW3aSPkELXtKFqFvUC+9FVYkbk8g0Y5qJdut7GjUErhsuo18uHLzg77/vW3SQOU
	 XC+DNTj8rsJm98YjBOWElt2RNvKfW+G5DLqnfdX5UlA8B9QXOFnAbPWyXToiHfzKNiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=opXd8Uby;
	arc=none smtp.remote-ip=209.85.217.49
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com [209.85.217.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8124606A323
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 16:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8124606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=opXd8Uby
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-7db1ef651e3so519095137.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 08:19:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797524341; x=1798129141; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XZcSe9p7hXPtKtsTqEmo9q1SAx8MrqqZFBL83DhgVy4=;
        b=opXd8Uby0xnlhiiJNp23jUR3JYYuoWTd0bdxixM+EEWJKWr912fZNhuZJTrN/DH7ov
         xWDVicVg31wuTS6whEuIt3Nm64uOpEspWrK3zS42sSvtNHZJaVnIl6YWOYUKi/9RfiP4
         ++eVUeZ/RX7eW+xX8GzV0Fo2BuZDBa2T3hReTDjGwxf3Q36mkAXqqijt0gPdYRyCS1a9
         nXvxzGZuUALF80FwZmyuoZbUqdN9ZYdtyTn7a7eP84ngX1wb/WPG9l46X2RyA8pJasPL
         EV33OKZhECV3wfzFDcfR+elTQ5mYXeWH/MqHwn4rOcwoJdp3o/70mMI/ISwAowUItDBH
         m5pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524341; x=1798129141;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=XZcSe9p7hXPtKtsTqEmo9q1SAx8MrqqZFBL83DhgVy4=;
        b=IRo6HlqNRIo6PbQz2eNDLPPkvXGXr79fw6gb9JK3miWu5Y5O4eM0HjirR2KxZDu5Wa
         qy98241sYGai5cS6kCnnFxbAOA3X/Gj1v45ZL0gSBU7r3lZU/CjTV3v2fIB7+zMT57U+
         9z6d4KNyV2CjyHSklUsr+e5BTpIYI9ayBE1EuufbAURvxkOhp3H/wB712Dhx8swb2x/8
         mK9o3hCEIcRTQXQXOB2XB/+YDrdLVqn09r7F3vpUOHZDay1HCOlItp12mmHvFhUmJsDg
         EpUs7thDEB5m/vbwVcccy+3DbJSNMWU2EtwpatQAA+U8i7PZE6AnxK6rlQKJMzvxN5R1
         PiTQ==
X-Gm-Message-State: AB4q+uEFSNDLFFP+yKbpsKoj6gR08vjtPelXNkX7PkdtNYKJHm3vAYyp
	f34X4W+HEmcP/PePEEOwtVExEEJ2fTo5XFd5nlkPVHTF15pSsr0maigfXq+n3Vf2FMw=
X-Gm-Gg: AZFdTZc4mgyG0gRtJWN4lARw/6eHeJx+eEmJSqMyRIB1Ion/FojYGKlP6A99TuvJVQy
	UstOD2QAevU+wKJ8Pg+C3HzxuL9e7FOhcfm9Uxxidrg87ZFLrce9IY4q38MAmcJRq533y0t1TNE
	DEQRxCPm/LmrODVfxVT8vNTxGkDMGkHdd21n/u5mPks44eLkt/MTKnAzYG/q2deQSBw/bKJpGkN
	ekJvhhYx4b+Kyp8gknTWlinAPddi8TC2sio+IlCOwe97GyYwrBf35h23o+0KHs59YF1vvMXxzMW
	KyrW98E7unfzEbHiH4CZ102LO5oOddHH5PWWMQbJSPzgMI8Iy/ZzA+e8Yy5DJ5V+Fwbl7ndC9kJ
	0daJ9NkTVb3J9+cHsimfGqgeUg/HcnqB+u1CRNLRcY7N33MYpkwlP/1cVYtrSBpLhjVi0/guz7r
	qvgeajAfCG/7IjPGqr33bhER40xg9kOtpO//lMftuxiVx710+2MGKYwV1INaEQ3XOIIVud3Sz4i
	z7V39O0mY8eZvco9Zht9/0nsbBKcdSpSlqnF+UxWUEUTVAAoNH/Nk3hjpRp4O3W3oaiPI/jVVjb
	+82z1mnx74BG4oQqM3nGb4ZBMFhHqFvmaO3p6/gtfuWkTDXm7ckJ6WIdqFlKJnumwW1xluzD56F
	HaWe+TnnMSyiMAZhY7FqKKXuNJBPYg3r+8rtGxc1VjeI9vppKHi5oif1/3mBP5ynsVRk7u6bP3K
	rw
X-Received: by 2002:a05:6102:c0e:b0:7db:10b1:6508 with SMTP id ada2fe7eead31-7dd6c38f457mr1251518137.37.1797524340470;
        Thu, 17 Dec 2026 08:19:00 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc07ccfd2sm2829083137.7.2026.12.17.08.18.59
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:18:59 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 1/4] doc/mgmt-protocol: Define discoverable timeout handling on suspend
Date: Thu, 17 Dec 2026 11:18:46 -0500
Message-ID: <20261217161849.754040-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217161849.754040-1-luiz.dentz@gmail.com>
References: <20261217161849.754040-1-luiz.dentz@gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

Specify that timed discoverability expires before Controller Suspend
and that general discoverability without a timeout survives resume.

Assisted-by: OpenCode:gpt-6.3-astra
---
 doc/mgmt-protocol.rst | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/doc/mgmt-protocol.rst b/doc/mgmt-protocol.rst
index c4e1421e3a5c..3de5b1380744 100644
--- a/doc/mgmt-protocol.rst
+++ b/doc/mgmt-protocol.rst
@@ -387,6 +387,14 @@ Timeout is the time in seconds and is only meaningful when Discoverable is set
 to 0x01 or 0x02. Providing a timeout with 0x00 return Invalid Parameters. For
 0x02, the timeout value is required.
 
+When the controller suspends, a nonzero timeout expires immediately. The
+controller becomes non-discoverable, the timeout is cancelled and a New
+Settings event is sent before the Controller Suspend event. Resuming the
+controller does not restore timed discoverability.
+
+General discoverable mode with a zero timeout remains configured across
+suspend and resume.
+
 This command is only available for BR/EDR capable controllers (e.g. not for
 single-mode LE ones). It will return Not Supported otherwise.
 
@@ -5336,6 +5344,9 @@ Controller Suspend (since 1.18)
 
 This event indicates that the controller is suspended for host suspend.
 
+If a discoverable timeout was active, it expires on suspend as described
+in Set Discoverable.
+
 Possible values for the Suspend_State parameter:
 
 .. csv-table::
-- 
2.56.1

