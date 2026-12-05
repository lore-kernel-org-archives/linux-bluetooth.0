Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452588;
	b=IvuubIsn8rNrw+vFQnh27Jt14e2elDyxYnRdW8GtbqBeeAHPj5tpFKY1dXBd8muZvZ5e
	 Wde1HybKSaLXOeOwNIw4C8n/BYiIwmSF/kvbmOcYrCf5JR6m4ss4bZxAgTqUVMAMOjIxo
	 EnLuKkNWaywGXangW8ok0IvYeJNX4TL7koA9TAnCD/M3rqYnme52iH4fEZgq8GAO/UmgF
	 LEzXE+n7wYDHZlJj8Rm3ifY7X66eUh1EGwl74NkTOJlwaSo7XAGhd9gAjEm5zQnm/ibvR
	 U+F1MqJ5nVcpRJZMh9JVmMhLGZAm959jNlh9fRdRfS+YL29qRFwYyG6JsLQ8eNdv4zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oD/S2arIGYQrQ2mqOnH+Ce4Qpb5q0Ex3AlEL/N8822w=;
	b=tiFEzDZGxEDOTkUL6Td7BmmBQry4FaZYj+0LQqdEVUPKYUH4u8uPXEb65bT9CTV5y0ho
	 02Q/527r1noDyZ3010Tixdaxkw2e3WeTauSdGKWxBgXjp/pBnzrcG8GNwyIErpjdy5TQj
	 sFm3ZUBkkLln5IlEr7CivvVGe0Kyzk5CZTAya8ekScEj34Uzr6wh4b0Y+mxfH9ksJvi5G
	 koCRC+uoaVsDabeUpz6X7iehpSr4EpZmAoF839/oYx7WSgfxQzDYgQ1EOB8Shv7l195bz
	 tyREC409t6vwETUDkknon5hqOraQZL2I79UhuoXDNv7t74JYIpl6C2hTIKEbrR+SPXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d62KCc11;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC6C606A322
	for <linux-bluetooth@vger.kernel.org>; Sat,  5 Dec 2026 06:36:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CC6C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d62KCc11
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-170135e43c7so3935156c88.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 04 Dec 2026 22:36:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452587; x=1797057387; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oD/S2arIGYQrQ2mqOnH+Ce4Qpb5q0Ex3AlEL/N8822w=;
        b=d62KCc11AQY9Z4M8jzzqAGVBQ+bfSUgw/Tj0ODMiPTuBY0Hu1T4YqDSD3WXG6xxvC9
         Ucmzz4hMn8Y5I0eZBEEiESWUqblnh1zVxxT3itCRItrMHm9ipD/N49pNmzJpoQQpbQNf
         06mOH59dM01mdhb4ZamhJTyMFD35b5DU8eSFGhYduGhYB/g9alSIZe5Qe8Wab2LpMKXe
         XJ8xQf4od2WS3l1hz7Mo93D1rGl2yU3/OadXTfwLX74L05T3M7NyM+gCm1OJ9eve4g9A
         XuLmxUcmJTrofLYttQdnvF9jrsuqPrhkO8pI4BXTqs62GOaqZ5JwK7sJJVZ9VOZRn+Lf
         I3sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452587; x=1797057387;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oD/S2arIGYQrQ2mqOnH+Ce4Qpb5q0Ex3AlEL/N8822w=;
        b=ua/GezDm7zlCKjBM1rA0/nqFnSERif6Vdl57Uj4bZJ47fgClSKC+IsAb1Np2eBBzPX
         D0YbjSBJwtSp501JDUCRhtAwiaMTmDuYZHWQ8oqH1FJWORFzxZR88nJ4OP/900xgZRXG
         5cRdsIF+T+SWSgig3iad4ShZt8UJDHNh72vhpBEfCZr5lcY1EZ+4KrWPvHweoK9+BTdL
         Ji/7zLxwudF0xt2C4LOw8/crqQ4AAbg+50TaaGSgDVBIf1z44gafsXMh3PqtdJ++R3TD
         AvuwILzanZNZ2qrLv9p8OlWFB4KuBXWOFbRFA8Qoc61JNEHIUGUIYG0SpCx+N2wEj3aN
         7l6g==
X-Forwarded-Encrypted: i=1; AL+hErE5nLxwbXoreN5mHkMuCAxjv3eabZN+19VpnXh8mLzIT5nczmqCv3weaP5310EhE3RNFRhZO2spWurxsLqYQKY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/0t4DfSoUAt86OdvWh3SOXDhP6Wsp1WIMy5Zz7VEK9jjm4AmS
	Sh1TeCEg4LxyapPN2XOdRZmqkNN/SRFIWtVCW845mxgRWRZIZP4znuxk
X-Gm-Gg: AZFdTZelp0zQmLA8U97VVtxXcsJVuFR841Sd/eoMT8j9hVDfdcEFzbfvRX5PdLm0WU6
	Acc8uA9veZDR/BkndT0Tet4zzkHMISnRxQK04GBnGOWiytPm+EzgmzBXpi7ZIWwC1H9yolfQW2K
	jOWxTFm8viyapAjqOlo5sifxAsk9cN+EVtqbdZeo8DHsMKi3nGa4eYS7ydp8B7Kjh/+QVMVcArL
	PLFnuSmqEw3/DcBmtpUXWLjEwTRzOkztD3YzRDhO3B5FGzpY+ja31faF0Eh+XBZGbVtiCzLr/IA
	YY1iEKqOO1eM+ocGMli4zwjRu32ZXVRq2JCNXAPpsRW9rPhInxdke6d3r/U5c564o6ca5GKHFUJ
	ooP2JU5tCS56h1KlJnpQQoQtu5FAGuyVpTo+C9TuL0BWBMlHaVFMtWeHAI7gEixBKWhQrNQcQmo
	A1ikDJTHnlLWBxx9oCRe7Ua9gxPX7wx+/t78mEbeZN2uD4hmoEfRtk1GJ/W3IPSQggR9VOU5x6W
	SKWwRw3fYDYJG6yYV6rIYUYiqiXJ1AbTMxvep7AvDdPhzZJA2Qok45j7MOUvMDz3+JJFJipXdI+
	IdRggD3Vry6ln6s3zllmwmYxG7Kd3Za0C8YHQ9XKAKFUSJnbJjuU82VftXkKEc6s9Nc=
X-Received: by 2002:a05:7022:7f06:b0:1b5:23c0:4f15 with SMTP id a92af1059eb24-1b5d711d083mr3646891c88.39.1796452586825;
        Fri, 04 Dec 2026 22:36:26 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642f101sm13623915c88.5.2026.12.04.22.36.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:36:26 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Praneeth Balasubramanian <praneethb2002@gmail.com>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] Bluetooth: fix an ISO skb double free and coredump locking
Date: Fri,  4 Dec 2026 22:36:08 -0800
Message-Id: <20261205063610.2523018-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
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

These 2 patches fix bugs that an LLM-based audit found. The audit checks
code against the rules stated in kernel comments, such as "the caller
must hold this lock" or "drop the reference when done". Each changelog
explains the rule and the path that breaks it.

The patches are independent of each other, and each one can be applied
on its own. They are against next-20261204 and also apply to mainline
(007722b8211f).

None of them was runtime-tested. There is no reproducer, and I do not
have the hardware. Each one builds without new warnings with W=1, and
checkpatch.pl is clean. Details are below the --- of each patch.

Tools: GLM-5.3 drafted the fixes and changelogs. Claude Opus 5.5 checked
each one against the source and rewrote parts where needed. I reviewed
every patch.

Praneeth Balasubramanian (2):
  Bluetooth: btusb: Fix double free of ISO skb when reset races
    disconnect
  Bluetooth: btintel: hold req_lock when triggering coredump

 drivers/bluetooth/btintel.c    | 3 +++
 drivers/bluetooth/btusb_main.c | 4 +---
 2 files changed, 4 insertions(+), 3 deletions(-)


base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.25.1

