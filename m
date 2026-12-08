Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711523;
	b=BZZIm0rbQhAVpkkfoAl1JhI2OPtM/jMEYfdA1BHI987kikkeFlP6zI5lEKxctWmzbrlq
	 eSArbwaHRnszhPPEAkOGaMDWPCO0vTxhvXLNzNS4N5EbDraSXxBxMjSZbTfM1/SnPII0F
	 oHpQB05o2IqMFltGKTCYeQIu9YLkoBb7gBs/2EqnSWecrpp+xZCNlO/HQZsme9Hgu/fra
	 ZHUkScrHIscFDJDJjf4b9qr24Firh3ihTqgGB7iksxr4hP+Nm7l/TgeblnfC6pVeJlRC0
	 r8kIfdl1fFKzPDlyO7Mu79F2zGbvgVA48SAewgcn1KrnfjLFF2UBqquDSKtU5JkLvZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EMSXgJAPoQU5LUN1Pu2iVFy+O/bM96icgUo5syQW3tA=;
	b=r9g018WlQbGw7yNWzXb07Iwi/PKtGpFQ3B/Vik7qNodnXiYM/1jXWMoSybnA88F40dHm
	 L1M0dvHhExcpYC1xIAxFRB26Qvgu5mEv83JkGbnp+bOvPpPbvgPR10hIvA9Wxi+cfjTGt
	 iEBgZukuspTJN23JI9DG1KvBnQFeiQSzdk1mcTEFBf0Pui1GB5iFryGd/YFtgjW2rlweG
	 58SuCCpoPlT1Od3Wg2PqgR4insOr0k79OeCr4dhH83ZYvcGgYP/7Pn83oYSdtl5Vrxz/I
	 qHcNF4B/GOHWmChpXT/xP8UKEFAXdNPeSAJDV3Og66pffxgZqvzG6xSkluHpKwFHPfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hJriKKdD;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7641D606A339
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 06:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7641D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hJriKKdD
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so53060b3a.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 22:32:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711523; x=1797316323; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EMSXgJAPoQU5LUN1Pu2iVFy+O/bM96icgUo5syQW3tA=;
        b=hJriKKdDRgquiMNq9ox523ZeHtyKT46OT+2xUMR5rX4xGZWREyz06fpsi49CVf99ao
         LiJqXV72TGfPnn9NtxlRYhAIioAPzMEnP3kPMeLTzwZZm5TifLc2OyJAf80+00/CE16Z
         HaQxRyLAioOV8yFbKG4ki4nSY0qv0xPhWuEXE4COTNYsaT/Q5bv7ZkkaBT+FMfI84Ngf
         U3WsDMHWiDKw37kB7azDazMKErrz9ZMrH+hI++VdBuzgTQxedo/USOunKlL807onqjlG
         8zjTJDX2McDPIHNeeBCHDbAvDkbvmNyogOIeB6U1fjxMtuoS4skDmYMHecWMiDntKP+c
         U+0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711523; x=1797316323;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EMSXgJAPoQU5LUN1Pu2iVFy+O/bM96icgUo5syQW3tA=;
        b=C5mADqAhlNNVrWL3SEjpCm5UQMQVHlfjY57CWdvXQOKlgRLS9gkqwc1EVxz9d7TstF
         tvGO2nps6x7VZvF/6rrLcFmaU/Ctzk0NqTA5ro564wSL8rtbFYYgn50iBQkq5bzajt1+
         JAO+aQ/I8BIOXVsURqLqiK7eD2sKEhW0f4O8UZYXxT4Fg9SPtzETxi6RXkg9v+TJfXN2
         TbfpZ5/BzOAF5lRyEEkt9ymWasyZeJ4U4DzyUVKPXtiG7o989Qpt+Oj8Hbfy+aSnHoJ8
         oY7C/RmVvrpvF2T6NYKkKvfBXl/ptChq8OSY572wdrK8NqaJ/fsi9utNRuXXVCiKBkP7
         6sIw==
X-Forwarded-Encrypted: i=1; AL+hErFL05Lm0KYU9uie3bYlkdGhV2n2d525YUpghj2+jov385rZvjTaBGrw58Yq3oP2nI5YFCURJ0yHnrBk7pZrZUk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPOe7D81eNazDltfMc/BgLhs55pfOkOQ66LCu96UvslLi1aesq
	zrkmSy46LRhLvhZy0+GvsQ8vCvbNNdYErwBdeAQvoQMZTw+qmTsks87O
X-Gm-Gg: AZFdTZfFQPhCMiF2NmSTf6nVUgV4Ltc1W2AVImTBjHTzsNALkvSp7bAfvqga55eGF6z
	TojB/RcanfGeJSe+eIwhKJ9m0rqUiP2WYmitOjKleJXdrjd9I21HhYPXFtJqr6LKIKcgvuIUomL
	Pt5BAttUK9MSxnW8Bo5xght7RcvRWV3hr8cLJOKJWqB6VMNZJNq+0h9H2PXMmuuyadfJOJ4gsGw
	r3uUPulyHWfxzCK83PRWW51P2tnh88t4EP0zJhQhWZ09iOn6Mnni+4Ljdqhvm7mM8U3L55hsDJy
	eaJTZPRxj46KumIV/07Ada+j+ji+5NRC/93NaQLC+W9gv3s3LE3pgvnDBuELZUovU778wD4fL3z
	Mf30JoYFLtXjRoL4PRo6c+4iaIUa06LkJIteCgEACj3IHPqhCr/X3Y6WVjTRAoc6QFx0sHNGM30
	lAxyU45+kzaHzXWoQ/TWpaikUSJrbcaHVmJT5EyVFGokmeeg586G0wuRqQRwxt8gFdocxYKcdnt
	oyWo0dM9kLZWdDB51FHXqKxBl1C4K5LcOVxyyN0cqe0rBc6YjFmPg6O/NGOY9shX5cbP9PxKZ/T
	6+nQyqDSsvQ1d0AvcH/YOzePhNZsrn7W5AXG1D0ZE5xK29RNEeKRMWjvZtn81SYzXfrh
X-Received: by 2002:a17:90a:d607:b0:3b4:1220:36fa with SMTP id 98e67ed59e1d1-3b5e0567aa6mr12517765a91.5.1796711522733;
        Mon, 07 Dec 2026 22:32:02 -0800 (PST)
Received: from G7XWH7K1F3.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bcfca7dsm2585574a91.1.2026.12.07.22.31.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 22:32:01 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Mat Martineau <martineau@kernel.org>,
	Gustavo Padovan <gustavo@padovan.org>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] Bluetooth: L2CAP: keep queued frame and ERTM state consistent
Date: Tue,  8 Dec 2026 14:31:38 +0800
Message-ID: <20261208063141.40033-1-enderaoelyther@gmail.com>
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

Keep queued L2CAP frames and the ERTM transmit state consistent through
segmentation, transmission and retries.

The first patch snapshots the FCS setting before segmenting an SDU and
uses that per-frame setting when reserving space, recording metadata
and sending or resending a frame. The second and third update the
queued frame and the channel in the ERTM send and resend paths only
once the frame has been cloned or copied, and the second also removes
the appended FCS when cloning fails. Patch 2 builds on patch 1 and
should be applied after it; patch 3 also applies on its own.

Zhao Li (3):
  Bluetooth: L2CAP: preserve queued frame FCS format
  Bluetooth: L2CAP: keep ERTM state when cloning a frame fails
  Bluetooth: L2CAP: keep ERTM state when resending a frame fails

 net/bluetooth/l2cap_core.c | 60 +++++++++++++++++++++-----------------
 1 file changed, 33 insertions(+), 27 deletions(-)


base-commit: da3cc02587c629420603df4395179ec82955c941
-- 
2.56.1

