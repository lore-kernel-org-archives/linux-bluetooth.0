Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614713;
	b=rVeJbqcwexbme0DRQilyzEdanOBTh1yQP67yJ9pLbJKT+76xfcagi0kFDZ2sB2mlUXsC
	 IxNUWW6/oAHaDPbMtT0WzirmStd6h1oQORSCaTuiGrehdxlh4+yEa0b4WmIhUzfUguu7q
	 hLMDq4w9CyXOC8ClAxtFZR/cEX8Wj1MTd9PgwXWAgEuhvnAS27l/CZ1U93uYOMc04iv4B
	 +d6xgenPhnRraCpr6C8BpESnFxmJNZHgs4X0T4ngwMoVH+Af+q58BHXtd5qFlCryVsOfF
	 0CHKTDucnFQ05n4emsEaZYLl7m0JpA5v+O08CzM+3pWEwl0tMf9tWZENqniq8sQBiPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zOcMRPCJIeX4MCB/MNMLA6AiXxp5b3o5I0LMUFUxvdw=;
	b=m6wt+wsIHWjMlMvN1iyjwIz6iAktoY53A6wQ/CjwhqUwwkMiGJDMTgnyQP8ax3caHPDz
	 vMkihBHKsVGXsY+RSLwcin8/tWWsUak64jgcogFWPBnbKC5drwn+qULcopdrRu4Sfahap
	 lQHI2xFmYsutlgFCfx+Ln7ribsghbtgAklQIiEKMlbqF/+CouMjH8en0XliwK/zq1eVrQ
	 R3XOblhFwpFsf9nAu1MVlvG3vjt0J5JXEt+A8Xk3H3EYzftdugK+SDpP0DN7rPbqiMrsL
	 gLBQZqtqgr7L5ll7AAs4SsKiQDHtfR+HxOd8Qgvj4jMmSykZX5w7wNPvSoEFODHQ9Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jLovQerE;
	arc=none smtp.remote-ip=209.85.217.53
Received: from mail-vs1-f53.google.com (mail-vs1-f53.google.com [209.85.217.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F641606A32D
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 17:25:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F641606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jLovQerE
Received: by mail-vs1-f53.google.com with SMTP id ada2fe7eead31-7db1b2b94b7so507213137.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 09:25:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797614712; x=1798219512; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zOcMRPCJIeX4MCB/MNMLA6AiXxp5b3o5I0LMUFUxvdw=;
        b=jLovQerEpO5mDBGPVHwLIiC0zFnuvAoTvAMAOoQXd7ai0DnomM0rgVMQaKPHc0dBWS
         SnF/2kzKmrNKm0p+j9WqQmOET33aR/upJgZMy2kR2PvuRtgAqWJOseqMUXJD7DtemRQt
         1dIrJvlRl/raFigOOqXWE+D/7KmanXM579hwQqdEU1FmMbZSKsNu4G5XwwT1eHEg7uFQ
         HvrIe58X6OTw4G9TuumtARBzVR9bK9HRtKVE31Xx7TofKLkSvSWYr8/3cuxd5Ourq5cY
         iyNfQU1AeWNd08N3OWb/4w7+6RN1dUm8qyphC553wzydzs5Cw0Z5IVxyzsxeTu+3Ipkn
         dXAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797614712; x=1798219512;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zOcMRPCJIeX4MCB/MNMLA6AiXxp5b3o5I0LMUFUxvdw=;
        b=kQTQKntwMQtQ8xlGfNJSIA8LTOC3sIK7EcMOk6psS/lA2IJq2a/2vleoQi7R3MG8n2
         pE4dv0+2rBoQTIPEcYYeI7VG6w49xYS0lRUQhYP5O+kJqr8KhUXe4F4zWJGaicTN7gYq
         Pnn9zgopAHK2ODkY03OvdzaHp0CZiuSSj/da/Mw4cES/eD8LCoHuZhmmqX5c/1n6R/WR
         AJD7A+Bw90zxX8JCNiUD0o+Iya9p1hdhGvXVMwkIZ/mc5NmyP9YIhqKMolh0t1w7JJxq
         smquhVqacDh+f0U2RO5XMhJqFQcmbwSxRGeLJc3ZXgbJ9Kq3Fyk+SrXOkaSD9Vt0hdma
         EHew==
X-Gm-Message-State: AB4q+uGnC9bIBVE84WY57o1IxPgID2VKb5XT6DwlvOZxtHkLiAL2uR5E
	OsVInilqljnfSQVwsVcrqMh9wPzkZDkUiAoTjrUIFgsBxZdJAY9iBys2hDk8Oph18ro=
X-Gm-Gg: AZFdTZdWGXfjfl8nfUNHsrJ8T/qyIZcKPc4gJX9eGTz6yqi5aSkYYWxFc3UHnBZ+stt
	hn7pK9pXvK9JGjUxHxqOIVAZN5TIAEoYU07ii80t3QmkPCdAbEHWDKSMvoJVuwVfVZ1PD8laSbE
	mvGcmgCMfdPiXpD3LD4CKCDjMPS7THaP1UehxkCGxkZ4imToVYb//dFRyeZJ7qFAE3xlahfU7C5
	vB2MY1PtjJ+GpKrAkR9jw5LCuNv3nc20tmvuPW9+mcEUQvYdyuVSskAvpUkrzKmoLeW7YOUpeg3
	HdQ0I5apivPF7kkDA2+SUUJQlBzkSOUr1NhXWh3UPNbKCylzSjNsr9pv41F2KRd1jRqQ21ez3xc
	QCZcUZSloWmBC0k0p1XIGS0lKO3IQtW/Sb4NXqyBv77/Y3wnw+HpJQ7Fig3tTfyjpc7ts+fqduh
	o9txygysFlYJhbC2pZfe8c8KxCZTDWZ9Y5cIKSuSF87DYYTbTojqYOHYXvS43IwmWyJpWB0nUR/
	ZV9zGPtCMzKOw26lLz2Ql6y0+im4xxDWJisGcu9ZvzsvTjkjy/V0ymPSW0Cd75+GXUCTarLNYut
	yywqBMg2lQiTZeoQweygYWfSdnznWQYfRU1ln0RXeh5frADh3ep2gDsfzTFqyL8cQmqDuhZdQBj
	Tu7YW8NMPPSlO3NZ0xFLbEipgCITousTKC2GHDZY2Ri00M7kjRFdgZdjffLpHaH58wohd6vI7Gn
	kk
X-Received: by 2002:a05:6102:2b89:b0:7db:13da:e31c with SMTP id ada2fe7eead31-7dd6c356ee3mr2474470137.35.1797614711912;
        Fri, 18 Dec 2026 09:25:11 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc07ccfd2sm3858860137.7.2026.12.18.09.25.10
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:25:11 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 0/5] Fix broadcast discovery after unicast playback
Date: Fri, 18 Dec 2026 12:24:57 -0500
Message-ID: <20261218172502.2092634-1-luiz.dentz@gmail.com>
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

Switching a bonded unicast peer to broadcast can leave receivers
without BIS transports. Probe Broadcast Audio Announcements even
after service resolution and reuse the PA sync established during
discovery when no other broadcast source needs it.

Exercise the transition with a headband and earbuds, and with two
separate earbud pairs. Both cases use autonomous synchronization
after disconnecting the ACLs.

Changes in v2:
- Ignore unicast CIS listeners when checking for pending PA syncs.
  Otherwise selecting a BIS can require a second PA sync and time
  out waiting for the transport to become active.
- Rebase on a59f742d4265.

Luiz Augusto von Dentz (5):
  doc/functional-bap: Document switching from CIS to BIS
  device: Probe broadcast announcements after service resolution
  bap: Ignore unicast listeners when checking for pending PA syncs
  test: functional: add unicast to broadcast transitions
  doc/test-functional: List the audio sharing tests

 client/scripts/bap-share-broadcast.bt |  23 ++++++
 client/scripts/bap-share-headband.bt  |  14 ++++
 client/scripts/bap-share-source.bt    |  15 ++++
 doc/functional-bap.rst                |  37 +++++++++
 doc/test-functional.rst               |   2 +
 profiles/audio/bap.c                  |   3 +-
 src/device.c                          |  18 ++--
 test/functional/test_bap.py           | 113 ++++++++++++++++++++++++--
 8 files changed, 213 insertions(+), 12 deletions(-)
 create mode 100644 client/scripts/bap-share-broadcast.bt
 create mode 100644 client/scripts/bap-share-headband.bt
 create mode 100644 client/scripts/bap-share-source.bt

-- 
2.56.1

