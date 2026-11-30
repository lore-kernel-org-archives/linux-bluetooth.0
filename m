Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796065463;
	b=kGERUGrOUA9eyUQzFLaUeKrktq2lFJD6nJCWk30LmYaVSei7fRZJ4TP+wA1afusbzhIR
	 zHBK6XiGgSOGclLi7WbhZZQIB/ekN8njUUv85cp+rM131RdN1huC4KctPf1Bf9wrzMM6x
	 5dWoErHH70RZA3hVpUZU9lk8f/JOGJNnNw4/uPOK2sOL6/DFHerMWoGMt55POiqgDteAG
	 1P7qSRz4yBHokW7Z1yjc/1q3UdrlgAZR36qyPtJoYzs1YbriNCMC1b0HDcQE9hmyiT49w
	 e8b5m2ePc9s6XSlVgMHdURf0EiHRwYKx2cOPyD67xqcs2gr0SnQdRBUbi5FSuykqDUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=TMs+U+JZrvkmInZlZ6vJuZPok6jDbg4pt6U0pC9FHmE=;
	b=pf/tO+bNnOqa5ILLozD0o1hMgO3RVO1oWuV+APHXkskvNoHzeAeUQ7d2NitOn6xcvuwd
	 bET+/oXvySMqeV4lU/HVpUvSCSLwjvCqP3panUmwM59ChJ99jQW55OJZVmqr2oMoCxM1u
	 8w2pF3MFijyuy1QgK87IcSW/A5IaAp/Ct3RqH4fdq25f7LCbepLH5R9aieLTn5PHMUIiY
	 qHPFLNMKx9E8wDbjoy8Gog8v/wtStQae9U0mafGNDsXNY4lJ5K10rTXxrywZVaFahsjt2
	 GxHBU6V/juxK8Y/kxNVcf8z3uZXoxAdjlEPyZWK+4ngRWa6CFN5IMFVraWXFjiXSv9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=ENCyEMJj;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A42606A31C
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 19:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77A42606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=ENCyEMJj
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so89162635e9.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 11:04:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1796065462; x=1796670262; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TMs+U+JZrvkmInZlZ6vJuZPok6jDbg4pt6U0pC9FHmE=;
        b=ENCyEMJjEOPupmwSkedZMRoc/iM3Iumxl+15fl69Tb0Kvy5WYChlGYcJl0lYFLf/qI
         W4lQJe8n3I02iqJwTp3FsV5GGjzDAjN7gLVqF4QkJjhAjMLB64BBO2jrg/Ow+W1WdDpw
         7ug6d6N/1zM3MNPdUyzsg/8DXn+k41YuUEKstRw7XSajrQsH/HHmvqtZ5Df5UEB9HCde
         3kUDTLLrCuebTGxUxdyj3XmoAjc4erQF69+X1Cyn428HhqXRlzZShllQ3xSwjgfoZHyh
         fBduiFI4c/IMHm09wlPZo4a8ss/0yceONKDSOtuy/sor2jK4LgfimsDPyLYIn8wT50LR
         mxUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796065462; x=1796670262;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TMs+U+JZrvkmInZlZ6vJuZPok6jDbg4pt6U0pC9FHmE=;
        b=nQMQ8+kFG4cxD7RBIzLX96skkHrGrLubWYUoN/B31r8yIpnBW7Q4Ai+64UE+hcwIWr
         Im7isqafJYGztUqFAjAkJ2CcCyBXafVRqnraA+tKvbZge7kgF0wxYPdO3/Tqa3EBI5JT
         HrM+HqDlAX+xjKtzcFNIR3P1V3aQY7inAAAG+/CxrbXLAwzuUVSjkH6yqotsF4oN4PYV
         l0t6SeHx8W9UvEQuIiKlP74fzF3mAnvXcbEJew9F3JgnaYQ9Rk9vaSfiFVxV+DQ4G0lF
         61iHhhZTYhd9O2tw3DRtCbYvEs0GVwmHXECw+qbxKI41h29JV2Un6VowZmTy8MPP0+Py
         xR9g==
X-Gm-Message-State: APuU4Z/qNLAQ26CEFbouhqy1seYwYKy1WgmMFKXLuCUQUAdPw+ZwoNNx
	z8QeZW5fawwg/1jOaNBAFiSGhnj20om2r8SIOrewY63x99wOLwYQYKLyy07bRcFk
X-Gm-Gg: AZFdTZcdtkkae7tr5PmWu/HF51MrcRFoIKapwjJGkwAQ0yzFFL9cMxTJZ194+KC5INH
	6J8ixT2kf/gwW5IHP0LzpCCBDFHVvJxw5OIT8uoGIUND/Foc8tf8N43qfReB6F20QBHKLFAt1HT
	VbhsvRAO4tgP2AJpjaWwwOr5Fgd5FCkkidS33Ypak+sqQ8jYat5sMkmbrD9LtZTGwZgdepTvtdt
	p37Xh5zCGcjFOVru6anN8KdP8Kz/A/MZ2QFqNrldo6/LeMq5tQAd6i77K3W7EcZW/cQX1tXs9Rl
	4YRWd7uBeMnS7ebVEjII5Ed9AM1W9kcABKQf91m1c4ve/MSAUzUgzYjFWD+ON0VvVT+KAerzGUD
	7Fn+5wjeW/3sSlAFPz4B7+npcjHBl+8yZDSwQkY+TvjUCGvyeapcTbUIisueNaFNH4iktV2EjRG
	liWf2EjudvJ47L+aOHb8TE0qzS7KFOZFOLBvfyexpzEw33apbWGWWoGVaNYDIfTmqP1ar92fXTj
	5vukXcxxiygVf9bczlG5+BfL4y5EXZOU1GkhyXRhEboXL959e1FzMFIg+aFE/bEbc1PdooNCE7N
	nf9Jqp4vXhX12kr1tcddPyzBaOWZrxlMMmAl0Lx5/YgdyL7KUE35DwztXoAXreaMYGK/OpFiQjq
	L1mI=
X-Received: by 2002:a05:600c:a08b:b0:4a5:87b3:ddc1 with SMTP id 5b1f17b1804b1-4bb88922c52mr642841135e9.13.1796065461529;
        Mon, 30 Nov 2026 11:04:21 -0800 (PST)
Received: from sp8 (213-146-237-228.ptr.skytron.de. [213.146.237.228])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b09bsm1727776655e9.4.2026.11.30.11.04.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:04:21 -0800 (PST)
From: Sebastian <seb.witt@googlemail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Sebastian <seb.witt@googlemail.com>
Subject: [PATCH 0/2] Accept HoG Report Map longer than 512 octets
Date: Mon, 30 Nov 2026 20:03:38 +0100
Message-ID: <20261130190340.201189-1-seb.witt@googlemail.com>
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

Since 5.88, HID over GATT devices with a Report Map longer than 512
octets no longer work: the Report Map is truncated, the kernel fails to
parse it and no input device is created. Several keyboards and
touchpads are affected, see https://github.com/bluez/bluez/issues/2814.
Mine, an Inateck KB05113, sends 637 octets.

Commit 952c08ff50c5 ("hog-lib: Don't restrict Report MAP size") made
hog-lib accept Report Maps of any size, since other operating systems
don't enforce the 512 octet limit. The limit came back with commit
96f1201f5ac2 ("input/hog: Use shared/hog"), as bt_gatt_client long
reads truncate to BT_ATT_MAX_VALUE_LEN.

Patch 1 adds an opt-in variant of bt_gatt_client_read_long_value with a
caller-chosen maximum length; the existing function keeps the 512 octet
limit. Patch 2 uses it for the Report Map only, up to the 4096 octets
UHID_CREATE2 accepts.

Raising the limit for the Report Map makes the Inateck KB05113 work
again: keyboard, mouse and touchpad input devices are created. All unit
tests pass.

Sebastian (2):
  shared/gatt-client: Add bt_gatt_client_read_long_value_max_len
  shared/hog: Accept Report Map longer than 512 octets

 src/shared/gatt-client.c | 40 ++++++++++++++++++++++++++++++++++++----
 src/shared/gatt-client.h |  7 +++++++
 src/shared/hog.c         | 24 ++++++++++++++++++++----
 3 files changed, 63 insertions(+), 8 deletions(-)

-- 
2.56.1

