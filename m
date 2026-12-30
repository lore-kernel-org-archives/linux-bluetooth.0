Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798632471;
	b=i5l1gNCutifrEsx1BU4sMf6O3pLD+g10XIc3GbDoahns/IvKSfS4Hg81lSCy1xj1L3uv
	 l31PilO8/KQ0UHR6BsDIVYsWnNL82yWKXNHV0d5ZQaFxXIhVS+3UTbzpKwhOP7fYddHN2
	 DZfntfDMr5vambgnts4hMgT0bqNLVCG/IYVZ7fuTu7gz+GYrZqbzkWvqPSDBqXNLpTGql
	 TZVNw/GKDe/NtnWHGGS7sHzteSYIJUSPnJGjdxyN12v4pSz7EXtG32Q3xbX9iDhvDds4P
	 4zn7pc/4+0A/ulChWxqX8ePw1Hbwc0o/Ev/hSUd0dhPSopHb4rNcVokNC4CIWlRS+OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=G0L2H32h+lEJr1LNpuvWoFARP1DFp7qlbjnhWWSwkRo=;
	b=S110nSjWWxpyF+OJ+XuhATSm6+KcwzAcNYgLDvSZ/ozGkQYK9l0P0CaY6OR46cJuTzTa
	 oLs5y3fejgFDtRjP6RfUQgd4+O3asxeG/pI5BsoxSMsTV9KEH8k1spsVFHJGKAM2h88/i
	 LSKnB62LP1i2DwQwfr6+oJ5QABxqL8dv4gQVKbPkFwg9LNnqBGcM4qDmf8MKMQJbbFDYE
	 V8pcCFab7NZipObvjHujiYyvJABsyZOq6K31hSSrHEYG7gkPdrKiG3av5Asad/YuJF2Le
	 3mpVL9VmWrN4Pnwyp49z1Zr65DS9y3mgcCKPOwmDosFJoyF1XKfrIVFFVxb06ZR1tMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iEzlWyKq;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C98606A31F
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 12:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72C98606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iEzlWyKq
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ef19ad391bso750677f8f.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 04:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798632470; x=1799237270; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G0L2H32h+lEJr1LNpuvWoFARP1DFp7qlbjnhWWSwkRo=;
        b=iEzlWyKqyaqvqLx6JYlWijMswLupiT0zIB9+2sI1QRFMMxxUBCVLvHUZK71ut1HVJm
         SmZowYX8FsTelmauaJR0XRkSou1I8NZuS3lmcHUG7zLCso7LQpXLsvwOKjwOabpnU+bl
         F6TTN1PRO5Ub4TOe1+cFynExRRSjqSGeRnnnWweDczs+PIi+dhwI8lUdoZPI5JVHUq+K
         w92rQZEOkaX2k9HZV4Zfvddtwqp0t9E7FRA231ZD0vCacALIEWXqswRgcHDD/BOyBTYQ
         2lwfBfKcmgSlWu7Bv/vO5zA3C1lfOhSM/eBLJ9UoS+zcugdnxq9x5B851Lm1XejZrRx2
         Ed2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798632470; x=1799237270;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G0L2H32h+lEJr1LNpuvWoFARP1DFp7qlbjnhWWSwkRo=;
        b=qRHGMIGuiaIrcEcz7Ollndl5CMVsx6l96fOV9+DGfphxRyYPNVU4mGeeNMHedvvMwb
         UzPRVs0wal2b7KhlnBVouKU26/Y7fX0RCnjj7QMhIrp7fQX/P5UQ3AX0jQm01MJhPIGL
         D0dfoqE1yyT+/0YIocV7p39n2g4defOhkm86IUOIXSI5M0I2qFGAEFo0L2+KNwm3ZmIH
         RRghWCIXgBRqh6KwLaAC6PJaAbQNkxA+TYEwe+9b1dgSBXY19qPuoxxYKo/SltndtJo8
         uC3oOuOYXx3nieFHuPSoXGzo5oz3DTzEY2Xbp0F3/KARmcVjI7jXm2Q/lLoQA23UyJK8
         nLeA==
X-Gm-Message-State: AB4q+uEKMes3Dxe8vNxCVlNC3ajE41w+1n+x9mK+LhI3QmuNmB5MZW7R
	gsCQmX8tPGcKtxFQUQ2e8QVbXqfCK+F4T17z0gobrsneMDY2e0PPXbGCsA4AKw==
X-Gm-Gg: AZFdTZdH6q+2WAaVg636453DyGbVm/oz51fFB44oMEHTdoFjy5rJhCYvwqiwaHM15Vq
	Ucp+OOeISkWYB56lqp+5JAf78JwcaGONaoN74QL+SoSDqLTHuychx8EJ3tUFxEnM9fxYs3MoMS2
	RCMJvexZVARE5Od0q+b1mZoU8/e0tNfsrqTksjOx0kTO199Qeb+UNfAmixpAUHaPDWwgLMwLLQK
	2ka09NoobzUXqLEVVQnJbktnCe9TwZGPu/oQU4bdlcCdFeONgWzg2QrOosn7gcVnXOAp0Z6Vn7m
	xE8hwKxgH+FtYpCNtcxdguO0nQh5mYXX5fkmYtoxaNoomtVtF8KvH308vCGmVHebSrsVJwuq8aU
	2jpjtpJrWi9iF38pVNJzexiv63VcTmSWKXpCJ6MNxFqa+cF7k+HoGt0pBJj/GWWqYjL+yzyPHZp
	RUQdMTE8RHhKi6aQleIUrcd5geOtj31MigWI8yI5lMVEjQM331Q7+zSxHAoIOJbGHJgvUO8Djop
	t5EhXPi38RGlqTrcpM/e07WgsRSRpaERjIp+teiFT6ZMhLIXI+EIAyqNvklQq4zjskVaL8d0oV0
	df5cdDnl7Q5hYJAUXhs97z0rZHezxPqJ2gJndegVy1UzjeUATwQDYKxjzt5OI1REEBTT2GHO9yY
	=
X-Received: by 2002:a05:6000:2c0c:b0:4f1:506a:d80d with SMTP id ffacd0b85a97d-4f1506ad9cbmr33712172f8f.1.1798632469479;
        Wed, 30 Dec 2026 04:07:49 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3bc:7f00:2919:6681:3446:5e6e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm50194183f8f.41.2026.12.30.04.07.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:07:49 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ 00/10] pa-tester for the periodic advertising sockets
Date: Wed, 30 Dec 2026 13:07:27 +0100
Message-ID: <20261230120737.1566024-1-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Hi Luiz,

this is the BlueZ side of the periodic advertising sockets (BTPROTO_PA)
of the kernel [1]: the emulator gets the advertiser commands of Periodic
Advertising with Responses, and pa-tester has the cases for the socket.

It is an RFC, to show how the socket is used: pa-tester needs the
kernel series, so it cannot pass in the CI before that is applied.

 - Patch 1 adds the HCI definitions.
 - Patches 2 to 7 are for the emulator.
 - Patch 8 adds the definitions of the socket.
 - Patch 9 adds pa-tester.
 - Patch 10 lets the two Read Exp Feature cases of mgmt-tester accept
   the new UUID.

Tested with v9 of the kernel series, under KASAN and KCSAN: all 269
cases of pa-tester pass, as do the other testers.

[1] https://lore.kernel.org/linux-bluetooth/20261230085422.1462650-1-rolandschober1968@gmail.com/

Thanks,
Roland

Roland Schober (10):
  monitor: Add PAwR HCI definitions
  emulator/btdev: Check the length of PA commands
  emulator/btdev: Keep the advertising set after a timeout
  emulator/btdev: Keep advertising sets with PA enabled
  emulator/btdev: Add PAwR advertiser
  emulator/btdev: Keep the set of a train non-legacy
  emulator/btdev: Allow disabling what is disabled
  lib: Add BTPROTO_PA and PA socket definitions
  tools: Add pa-tester
  mgmt-tester: Accept the PA Socket experimental feature

 .gitignore                |     1 +
 Makefile.am               |     3 +-
 Makefile.tools            |    11 +
 emulator/btdev.c          |   363 +-
 lib/bluetooth/bluetooth.h |     4 +
 lib/bluetooth/pa.h        |    91 +
 monitor/bt.h              |   174 +
 tools/mgmt-tester.c       |    75 +-
 tools/pa-tester.c         | 13425 ++++++++++++++++++++++++++++++++++++
 9 files changed, 14127 insertions(+), 20 deletions(-)
 create mode 100644 lib/bluetooth/pa.h
 create mode 100644 tools/pa-tester.c


base-commit: 51e6460b50d2d9f83311f35575a42f7e13787cfd
-- 
2.47.3

