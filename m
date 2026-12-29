Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.11.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565329;
	b=xOBGcv1GdBWwDjpmZH99PD2cO3Dvib4HHkVdX7Ijcke9PnWPo9dZKibO/yaFaX3RWgcc
	 YiFEZ3u1jOEPGC04dC5TMCzaDBvoWzXiRCsRz3evj9aoi316u3P9sd3nvmtA4fAdfmV6q
	 bg7mV56bHUnZbYUjXGQrPA8pgW4JoK17QrpTcqMWkkkJ/wjMWnU0Ds4v1r2UIDwdi/HZG
	 Gw+IvMGQPq1XwMDByjy7JcEa2hRyguSjvanQz2R99+sSCbpwTs2AuNAsfa2xxhX1Ouexp
	 /zEduhLLotS/szo6l6L3l0JXcUG/1/xWdQ3iiIR4vb1DuRMZmMvwb1mh3CNbDKT+MAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565329;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-Mailer:From:To:Cc:
	 Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:
	 Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=ao3qW5vxjjdt95YNwQ+sBsn+zrtrTfeIzaLtrhZ9W2I=;
	b=jhm5YExJOQQ2K/vx6LTUBPtKTkkNqE43T06U3NSs38vX+LZEHxjKFokhBpkd9IzYIQ0E
	 DKoMf1beFhdVa8zT4dYZgFd9Que7FZMnb7Gk/1KDTfIupp6NtuZ8yVNnUvKmhswFCqKYT
	 SzY9RAOTLioxsoJcfreg19iIxlAdykqpV9tGdFUhxrJ+YBBJgl5wGvRK+OfbgimfujUWU
	 eJrBRilbOw/CKMgTH4s0Z/+gWvuZetOqPEJxm15wrqxRB6h8dxWaVJMaE7D4QA0kMRo2j
	 nSmbRVr5QnZGK3T++TgHio/sdg5+TzY5ROOd9xS4d+QlKrOWlJwPWlWEnaXsEVeSC4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jarrah.ca;
	spf=pass smtp.mailfrom=rsend.jarrah.ca;
	dkim=pass header.d=jarrah.ca header.i=@jarrah.ca header.a=rsa-sha256 header.s=resend header.b=Zn0JBBfD;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=EPmr3ns4;
	arc=none smtp.remote-ip=54.240.11.30
Received: from a11-30.smtp-out.amazonses.com (a11-30.smtp-out.amazonses.com [54.240.11.30])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D39606A31F
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 17:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60D39606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jarrah.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.jarrah.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=jarrah.ca header.i=@jarrah.ca header.a=rsa-sha256 header.s=resend header.b=Zn0JBBfD;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=EPmr3ns4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=jarrah.ca; t=1798565328;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=aR2pfWUMmL36KhNKcFe0piL/8FTshV8ziSdB9H5mZ+U=;
	b=Zn0JBBfDkVnDnXBB76qzCya6bxcxjO/Ae0iPJfplhHEA6TD3vTQ1spOBs3WzqQNB
	Wydlqt9cntTMdMrqaEhqOIV72VScSU1i0hFj0aJq2UIcdqZAC7Edr54aNbF0ptJV11B
	dAXKtp7tviFmJsYJAvZmDHR/bc351VoCoQ4WJb9I=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1798565328;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=aR2pfWUMmL36KhNKcFe0piL/8FTshV8ziSdB9H5mZ+U=;
	b=EPmr3ns4ZIMfClooZii9ZgH/Zm+1qBOMJFOuTd5Y0lLWKhC9GDXJ+6UEsKAyPbGQ
	MnqeZ+4sfkVAy6LK6cxcRPRfcFeu3bBv4/ve4+2QY39KqFp4hja7CZKc5lkXXbj9zaG
	AiWxM8wCpiuAC8CGmV1tXMJCWywQtp1NyvHchPtQ=
X-Mailer: git-send-email 2.43.0
From: Jarrah Bloomfield <bluez@jarrah.ca>
To: linux-bluetooth@vger.kernel.org
Cc: luiz.dentz@gmail.com, bluez@jarrah.ca
Subject: [PATCH BlueZ v2 0/2] Fix characteristic discovery on Roland
 BLE-MIDI keyboards
Message-ID: <010001a2c2d8f5bf-f308022c-8827-492b-8a68-8ed353051e48-000000@email.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Tue, 29 Dec 2026 17:28:48 +0000
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.us-east-1.QlEIz1dpwWdVJProZ9oteN00OC4RP4aREVQL5JIpKhreRJ8aLpWI3Q2r0qCOXrPwnNwrJBdLydH72SKd0bSoxT9BYuiPd1Nho6YZlP1oaq0yp06Uk3q7rhcZRmi2vZb2ZyeMBFd3nW/BaTkl5DaXnpLnsdL9E8ECqiylNK5jy2s=:1.us-east-1.bUdgMqWxfG2SVsrQjgiKGviqCgupN9bd/NLnQooLs3w=:AmazonSES
X-SES-Outgoing: 2026.12.29-54.240.11.30

Roland's BLE-MIDI keyboards (seen on the FP-E50 and GO:KEYS) answer
characteristic discovery with a Read By Type Response that mixes 7- and
21-octet records under one declared length, so the BLE-MIDI I/O
characteristic is never found and the MIDI plugin fails with "Failed to
obtain characteristic data".

v1 tried to split such a response using value handle = declaration
handle + 1. As Luiz pointed out, that is not guaranteed, so v2 avoids
the mixed response instead, with the hybrid he suggested: ranges are
split where the size of the service UUID changes.

Tested on a Roland FP-E50 (firmware 1.23) with GATT caching off.
Discovery uses three ranges, every response is well formed, the BLE-MIDI
I/O characteristic is found, and MIDI output plays. An HCI capture of
Android, which discovers this device one service at a time, shows only
well-formed responses too. unit/test-gatt passes, and the new test fails
without patch 1.

Changes in v2:
 - Replace the response splitting in gatt-helpers with split discovery
   ranges in gatt-client
 - Replace the unit test to match
 - Drop "midi: Send one MIDI event per packet": the FP-E50 plays chords
   sent with running status by current master, so it is not needed

v1: https://patchwork.kernel.org/project/bluetooth/list/?series=1255772

Link: https://github.com/bluez/bluez/issues/604

Jarrah Bloomfield (2):
  shared/gatt-client: Split characteristic discovery by UUID size
  unit/test-gatt: Add mixed UUID size discovery test

 src/shared/gatt-client.c | 80 ++++++++++++++++++++++++++++++++++++++++
 unit/test-gatt.c         | 80 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 160 insertions(+)

-- 
2.43.0

