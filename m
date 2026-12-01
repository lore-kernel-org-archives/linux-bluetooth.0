Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154800;
	b=SUrP/35MaM926be1dsBvfCHq93dVwX1v/o2EMaKje7eaiuZ3RrQwrhZO7OVzaU+uf/0P
	 3ynK5TZUmW2eAUZlnridD6ow6qxoHLExrbOhEHXBjt0hb9qRyOJC3wNTs1ZP+gHVs6Lbv
	 ouix6q0u9AxBaey+pWHFHGQEyKlAS/7WZctz0/BitXNjDAE88RTz5HEsp8jlX9+zUxhTJ
	 AYjsHgIIWIE0suFrAUQmMfRDa5KBDJWtuNrB9QPUI2GtqRn2zYv0pPiscrh1Ur56STYKm
	 i+N7HuMKAv5CDIz4LXDjxUhXrTqMyqkDNmKfKH7P5XHkEaReLv1YcCV/vYhShS+IG3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fIIiGRl5wfAzcO4V1HcQmLRNkTdiKLMktoV21gdS8+w=;
	b=lXQTzJWMnDIrM2tc1w0dY3GPuQz7R7nOuiL9fsJWuVhP0tzzCoEpoIkT4eUVXpTGY2Mg
	 2EQg/3NJAPr3Oom3VLiHmDqy1wVnq2X1vav0B5NiZQKocI+Kdf26yZ06t5HqLHlcr1STY
	 ZbmyEE53dkJUGP4uWHRxkc+tgn8p8efYowv/ogy/HPY72/G5/6OtWQ3jCtLyPVEOXGHoT
	 f5FMnU1jY6BAY1EI69BTPvDe75JAtzBrBnolmKtBXtoW5kL1JcSqnjEN4qybZnQD9QPS5
	 Mnte5NtCSzlBF5Uih1Cfoj84IpuQQuq4Yup1KNL57bvWpPvYDXgmIUJpu0zuHTRYcKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=gc6soKp9;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD3E606A31A
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 19:53:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDD3E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=gc6soKp9
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so99012725e9.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 11:53:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796154798; x=1796759598; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fIIiGRl5wfAzcO4V1HcQmLRNkTdiKLMktoV21gdS8+w=;
        b=gc6soKp9754FEzdixVMhue2YvHOsurRq1p2luvT4BETk0JuhcNEOdOVEH/lNOXSfxo
         nBBrGlu5toQL7dtn3ZnV5UYTRosOtg4QGQXz72DrYpzcT88R79NDIov9C7GRYHE+t8Tz
         41yzgNg8ooTSvqeCMHDXA2XIfPTpdBdgSra0U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154798; x=1796759598;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fIIiGRl5wfAzcO4V1HcQmLRNkTdiKLMktoV21gdS8+w=;
        b=1wMzfpOzln+GKKfZ3TApdRNcm3a6X/Ocu73kWYxhlcw/4ZVTqEEAFkGxvbc6UyGeX9
         5HslkvDBV4ilPgiQpOam/DFq7aqrCK7KATBZH9Ct+6N7LfcDADfcPICKpnE+pCt3Ue8t
         etGMRVEizFrRZ0b8OmrTQ+BfssFm5/cW37+U9v/3K9NZbMzATCpSvjLxpASZe4cD/COM
         4nbrtjm9F686xwML52YWUFarOBh6oPA7eZXw4IIBw2eHutASZLWeV3Q4NpS5TSeg2v1y
         tQd5zh7Z0p/XNcHwtHP8I+pMlg6ZJZmRypHKiXflYA8wlEHiPJh64rLFn0Ho7n5JfAC+
         8tKA==
X-Gm-Message-State: APuU4Z/nMdi/COJl6pGyZiGWUD27xW30PjdfkD1eO/gf4GVDBJKIUGII
	lW2DKJhnzbCJcEOA6MfzxODrZm52nhgC9Ua+Qh9Kv2imUyKVMPri+tI36ISmRzJnRySOnxw7Qb1
	Pn6AP
X-Gm-Gg: AZFdTZf2nfVOvgrMUxug7LAm9+HWEbWIM/BmcMMSiBWRzui4k0YZ2HeKESLTMMuvUGW
	EzpQNded/Utl5nFSVhd9gsfCc6bO0aqPbBXeDqQxEqC2PabK1FMfTIC9ZC+6bMZ+Vqo0s9FMbxt
	C9n0nzaqdlXmsGAOXbTajaytl1Rp9BMakpjqDrA1cQKzUKmGFB2QPCI2ykinwHlYc9QixDBXqvc
	PXuEKf0gJPV4Xtjtyg7GN9XP/mY2MLXNX6VsszogMKm/DzTdojOAQwB6oLPoT/oGAX5MyRUgfpf
	JNDwubecQ1per95x1QMoPM1sDVCemZwARYKMVNcbsKvcT6UsRJFXROure1IDXqWoshachoVmIEf
	DaxEIb1BGxTUwIh28z+TLXzw4n/Uv3XI+dIyj8QrxCh7AZIke8EIk37csGoXgs6uQBb7vQM+IK1
	SMU8EpJfXX9zE5HWOopqPCe8xiD3AQrSZTmlhsjND/Q8dgK6N3mjqqwdw25NV4XsppjHzfwr8N/
	0I9iBmDd9kveyKF0c7YpB/yxVn0KD05tTg73rX+zBR74qf1tfgGqS9Vgz2/lU4vfqGmJlyiAC6h
	Y3I/3WELpNreX9fwOx7hqaeEO0C9ho30E8cB0VAy2dLmIXhxfKChFocU2e7TyDVwTA==
X-Received: by 2002:a05:600c:1d86:b0:4a1:fa27:df7c with SMTP id 5b1f17b1804b1-4bb88922972mr793214995e9.34.1796154798265;
        Tue, 01 Dec 2026 11:53:18 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:ee93:d613:741b:a9ba])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm71343451f8f.49.2026.12.01.11.53.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:53:18 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v3 0/9] Fix GATT over BR/EDR
Date: Tue,  1 Dec 2026 20:53:04 +0100
Message-ID: <20261201195313.3564498-1-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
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

We need GATT over BR/EDR to pass PTS qualification of a dual-mode
device, and bluetoothd only handled it when the remote opened ATT and
both L2CAP MTUs matched:

- the ATT_MTU was our incoming MTU instead of the smaller of the two,
  so a remote with a smaller MTU never finished discovery (2-3)
- GATT discovery marked the BR/EDR services resolved before SDP had
  finished (4)
- EATT was connected to the LE address next to a BR/EDR bearer (5)
- LE only profiles (BAP, VCP, MCP, BASS, RAP, ...) attached over
  BR/EDR (6-7)
- bluetoothd couldn't open ATT over BR/EDR itself (8): it now does on
  ConnectProfile with the GATT UUID, Connect() is unchanged

btgatt-client gets BR/EDR support (1) to reproduce the MTU case. Tested
between two BlueZ boards (Intel BE200 and Broadcom BCM4359) over BR/EDR,
next to A2DP.

Changes in v3:
- shared/att: new bt_att_shutdown(); DisconnectProfile closes ATT over
  BR/EDR with it, so the disconnect handlers run from the I/O event
  instead of a direct att_disconnected_cb() call
- DisconnectProfile during ConnectProfile answers the ConnectProfile
  request
- ConnectProfile returns -EBUSY while ATT is up or connecting on LE,
  instead of a false success
- the SDP record is checked on connect instead of probe: a GATT UUID
  first seen in EIR left the service unprobed after SDP

Simon Mikuda (9):
  tools/btgatt-client: Add BR/EDR support
  shared/att: Use the smaller L2CAP MTU as ATT MTU
  device: Don't override the ATT MTU over BR/EDR
  device: Don't resolve services on GATT over BR/EDR
  gatt-client: Don't connect EATT on an ATT bearer over BR/EDR
  profiles: Set the LE bearer for TMAP, GMAP and RAP
  device: Don't accept LE profiles over ATT on BR/EDR
  shared/att: Add bt_att_shutdown
  device: Connect GATT over BR/EDR with ConnectProfile

 profiles/audio/gmap.c  |   1 +
 profiles/audio/tmap.c  |   1 +
 profiles/ranging/rap.c |   1 +
 src/device.c           | 175 +++++++++++++++++++++++++++++++++++++----
 src/gatt-client.c      |   4 +
 src/shared/att.c       |  63 +++++++++++++--
 src/shared/att.h       |   1 +
 tools/btgatt-client.c  |  53 ++++++++++---
 8 files changed, 265 insertions(+), 34 deletions(-)


base-commit: eecfd959cf5ae9a24ee007975439747779804be1
-- 
2.43.0

