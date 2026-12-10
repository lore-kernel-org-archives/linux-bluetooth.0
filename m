Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934874;
	b=zJuGuUSylW0mhPxW+SUaMpB+e3zNhUnCDLkG0ZE4X6gbK25Yx/7QBekxnuoy2lg3twlE
	 DYs3eDZN6cPdlPf5K39aAEiH2FufRqJDihCLcm+C10BNQ+KObT2PnrNEgvycLkY+673QQ
	 4NTS8jqschBvhB46fz4kXihi6q5EJrxuyZuoCg1JyMg6g8/1Ixoobb0dTyYO7w8AUmuQc
	 7AAN2TRahu7MicDrtjb9qM09MLWZJxhaxowZXHIACGSU2J+GVqXWH9v4iCscSRjFn7Nlh
	 3v4JXTiVSE2/ZHTsXZEXDnLlKpHWUkpxnT9VMLE+41P/MpYg9nrhdnfKjc7K2RY+2+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=d1DhoJO+cGlLuVsbzmB7jvQ+ACiJcy0820zPhRv5aR8=;
	b=p6ZYrqd/A9vF/XQ5LfcA5pe4FJjET+3KZiG0SbqMCA+5cWJAW91bdCGstJu9eKC+JOnP
	 2DfxR8ye6Lv48jMUqodUL8TX16xP3Do774NoHnKX1FcVYYbUmwlLDgv9EPRwCcZSuFvTf
	 QKm66hQAQnplCUnOd04xKYKVvLPE2+yD+fC2Wfo0m7jGBakQ3JTGB577itrXS7Cs+O7sQ
	 V8GlOVN1A/IuhgV6tNLZJqR7i/pv60OUHMKEXXXQdiI3PgIklAQy/aF4mTWpRuaBavYOy
	 ZE7gRGNhVUJqMIEek5YZEiXdItEX0Cy6263uYcfGvHdRpq2m0Qgaf17FqKIGKs1jA6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XdMgiqAK;
	arc=none smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AD52606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 20:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AD52606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XdMgiqAK
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-99e81f5ec91so67604241.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 12:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796934873; x=1797539673; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d1DhoJO+cGlLuVsbzmB7jvQ+ACiJcy0820zPhRv5aR8=;
        b=XdMgiqAKdRZuaRksushyHfAlEF1USEoW+z6BPxKr72RACoX0yFvElBGF5oCCiLf1na
         HRJJGJkyki1CjD9e9aQ93yQi7zK/gQa93uvhknFoqZwTVKmKvnEvgSpXCtnpsxN/fcgx
         VpcRRkwfqQdGNMDHDfhAO365KJhWgpVp+kjlWyMCEom0q9cHvIn9t5ues+3bnW3Y+E4L
         18+OoKfM9JK9CXs0xk3wc0fF6D1i1t1a7iFAM6sOroJWhBx7Uczn1g9LrRC/OJ61qm6t
         b8VBtmnzFeCor9BVc0/AuMF/Og4Z4mCMU9ipNX3MLqPLTYBDdKXScaSCvLUApClswoNf
         5/yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934873; x=1797539673;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=d1DhoJO+cGlLuVsbzmB7jvQ+ACiJcy0820zPhRv5aR8=;
        b=KtvQFgtcl1T5i7bf1gXO7AaUKi/x06TSn3N4RPqOvNc6Vgm3iAhhjZkL0fTs2rQnCO
         ZOkAwfdSwqhW1EhxiCq6VMcjCW+zz60qC5HhgXIrKP7lYrjisuEc9XRjRq9ny5kFc1Ir
         RucKAH+4D+25YdCBPB7Gv4RTL6XrP0Wnyzo+FDYam4+RlWuNgHkEZS7Anj77Q6Vt1wbE
         gNoGYCxTRUjZPpr3QOy5fQ8mbnlQfjxyDz4FeSwwitsj6MnNgRR2+5G1fZhu9qmayyJq
         ZoWmVpx7sGtfP/7LF954ia7AUFE5AQFCxLL3THgvhAoXMHKmQ5FzW9LYPwIL0BRp3Rpg
         qAGw==
X-Gm-Message-State: AB4q+uHgzYc6QZfihSBKd9/ZwHw87K+A1anwWVt4z5UgQilGLys5SS7E
	h3gy9PxdcaMLEEMx4hVi0MzTnxVxh4E3Pnp52RZc8heGVV+2hSWWdE6zqE6+XGWm
X-Gm-Gg: AZFdTZfHfArvLG0YmJS4Tleg8XV2EdDokkoYvaHQvYGbqs5+IL1lAnZA1KvLh7BP2qR
	yGpZzW82XvMIlRZsx6POGm3CzrXeWTJWW/dy55YuKr8qGkCzr3KSEABy0q1LU4uEX8SfFnX9wiL
	gclJPEm94sAnM+3YYqFtzv+c3lWoPaFc/a7LjOKx2AvnSzrevNp0OTP5iqU5CClMQwR7tQUyqr4
	E43SQLyZ0FvtoAYDGkItOf5qs3t9zagOLNHI5XCHmRmZZ5cMO3g3u+HjidRGJG5wGNxvlgmWv6p
	oVBBYd34Qn62jEb4nbb0WzfqWEb//CcqdGd98Pw6ZhBTjqkUS++Y1mnaqbUcqkTWXCvXG9MWO0x
	8DezUm6FBW3S5BI1NcEOaSWKoFDZpesmrR4Bq+AS4KCnvToylVQTAzRIyBPCjaGHD8IiASePWOI
	lsKOD5kcIkAjOfq5uspHfrhT+tECHTplU5QFm+MhrBH/EqLQK2toGkszKxWr+kn9w4HvfC9FBoF
	RjFd41nqfZ7gf0HYSqpMXhR+958b4HjQ7yOeQ9l6Z+nBrCErOw3Wf9xyjDQ7faAQdpfS2tQx5GE
	XtDjfSpsYGP/AzoRLEVzixIr0szrcap0mH/b9cQTcXd/iLqZus4RRUThTSU8wdqJ9zJprcgP8Um
	JoIqLjYQ22ntGmIb5vL+NwJdRQXmyO10CLbOW4ZQF6O8RwV3ibSeyJ6s=
X-Received: by 2002:a05:6122:895:b0:5c9:ae70:e784 with SMTP id 71dfb90a1353d-5f067477e75mr725176e0c.3.1796934873132;
        Thu, 10 Dec 2026 12:34:33 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f067a742afsm182729e0c.7.2026.12.10.12.34.32
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:34:32 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 0/2] Auto-accept pairing of coordinated set members
Date: Thu, 10 Dec 2026 15:34:21 -0500
Message-ID: <20261210203423.3800647-1-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Once a member of a coordinated set is paired the remaining members are
connected and paired automatically. Since no Pair call is made for them,
their Just Works confirmation currently goes to the agent, which has no
knowledge of these devices.

This adds [CSIS] AutoAcceptMembers, enabled by default, to accept Just
Works pairing of devices whose RSI resolves to a set that already has a
paired member. Numeric Comparison and passkey requests still go through
the agent.

The functional tests check the central does not call the agent while
pairing a set, for both Secure Connections and legacy pairing, and that
it does with AutoAcceptMembers disabled.

Luiz Augusto von Dentz (2):
  device: Add option to auto-accept pairing of set members
  test: functional: add BAP set pairing agent tests

 doc/functional-bap.rst      | 27 +++++++++++
 src/btd.h                   |  1 +
 src/device.c                | 10 +++--
 src/main.c                  |  4 ++
 src/main.conf               |  6 +++
 src/set.c                   | 70 ++++++++++++++++++++++++-----
 src/set.h                   |  1 +
 test/functional/test_bap.py | 89 +++++++++++++++++++++++++++++++------
 8 files changed, 181 insertions(+), 27 deletions(-)

-- 
2.56.1

