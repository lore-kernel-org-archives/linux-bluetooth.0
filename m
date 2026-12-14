Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269314;
	b=fSCjxxUjaimgS4Usp0JcOPl7hLJI9FxQRdnSdMViNNl+TqxQniRmMwTTKCNYo8DVXJfY
	 HMca4deuBRdsoy0wvAMk7eWKxiS5quBxzwyX1/YC/AAcMxhtEsk6cr2ABtx5Rq+Qee0eG
	 OagOEZlFq4zQr0wVthbu1aCUA2zTzqwdDqXz9bC119Xv6UJUlrvjYrD/CptIg/riv9cwz
	 enbMhVQ8D/K6tmztGVaQ+ZUBsV76kQqppyxSxOeyR3iJmPneI/fRmOrdzNFOVckL0b43Z
	 QpnN3f9zBIfndJrB/IdZTK58Elc4fYQMRJFqTdWetFJGp2zFjAVsFQ0dzYTe8IbFccQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=J3mzXRXiAtnf4ORIlEBPUeQFhlfit8t0WUZYBE4Y/7E=;
	b=vz2qtEPtqNtxJR218rNtiQY8ecvJLIsj9hAE/C5zp7UqvQ+nqsGmsT+FvX41OpKpmkzQ
	 mUPLkSo8I945CDcqXMQMURUZdcNF9apMcT69tEIcz+RKA3obZGL4cZrZHrqSP0RCrkT89
	 T4VOmUCCImQT4iGH9IAbHQ0jmAH+3zrMhw7V2PCxtqgf4m7t4SLfPogRSG4FCEzi0KKfl
	 O7eYSfWOy1FMd9xs87Pc0UijKwHrews95eMgpT4UHwgYNY1ZcQ08o4zT8A9nbjTCMKatK
	 JKly+Yg+omyFqu1YNV4i0+ZLYrtxr9uskDkOhT/Sk8bQ5Avb+s9e6fBgsP/wLCykEBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NlP2c6bQ;
	arc=none smtp.remote-ip=209.85.221.169
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com [209.85.221.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A67A606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:28:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A67A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NlP2c6bQ
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5f0394b923aso2148302e0c.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:28:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269312; x=1797874112; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=J3mzXRXiAtnf4ORIlEBPUeQFhlfit8t0WUZYBE4Y/7E=;
        b=NlP2c6bQ8R9fzI6lJ+T8whn5FTmysaodB1UCOtZpIGK3YpU6td1xz1qdD75/YKVY8W
         n5xXLqVHCJ2YHzoklk60COLCH+x+eTp1pSEpQLBDMobWD2HTiJlKlSZnWjlDAXeUQMD9
         /UBgsqk4iqj4adP6y5NNtpJAvvXdJ2561x3DnJ/54uBYsjU7oICb7yNeyn8LTH8z4TFn
         bqaOgAkQ3ErzamJqXiYRPAkWuHnFy4Be248ftYRjAmu8tXFr1jv8T1ZfDCVNQF0vrRSy
         LATUC0X0lXyTLcJ4+oYhLRLhgvbDHYP7BPd7KHu4uM3OVKSzZowDfAd/89USFnZoKWfW
         nJsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269312; x=1797874112;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=J3mzXRXiAtnf4ORIlEBPUeQFhlfit8t0WUZYBE4Y/7E=;
        b=o8tPpMhHlsqmIADUujiekvnysZydTCTUmE2EuBa5sYlbqNqMgEzzpe5+Mu0zpx1Y8G
         Ph7oBR8E/jRkgZmTNDcvYX5SM5PaSYJZeznUzgIUgPlATDHO995YpwPIUGY/IRdrClt1
         FhzDYUDRhlXDxkRtvCeuMQZ3KpDs+BIR4MkyL8ZXC4ut3wrmy5o1tvZ/B/1l5sbAQ6/+
         RfEUbUTh5RVLzl5Ljv+As9Tzv1AGVSRW9eelCk/xA8kN6klZq1HunWj+0fhi6o5J9Q3t
         rFTM15Bf2191+1GYoe3d/rH12qBl/Db9uE2B7cYU55eAs4sP4WMwJy/J083RrtHQqCeE
         b6ng==
X-Gm-Message-State: AB4q+uFFRcWIGONkdq9B+bV3LNrBIjV1WQ31u8ytDflfgRJdq3zq6JL1
	9EJ+OcYMCblN6sAq3/0E0VqU79DFaz7m0FA1NR0zzMvt4IjxZHdsEqO0wdPE4r5N
X-Gm-Gg: AZFdTZeawuvpDD2GBFw0aMHT2nxcnCZcGjMZtKMYIt3Tt5t0HltuqIRfU+0i1eEuWNx
	yv56tqsf6R6/LrrWWWE9jg6AHA5wSHTxyBz3Y1EmwMKPhMosIG0dwEGjI4R9UCdg/zqWaRWjpBn
	fqQ4QtvT8gQKjQN14Au6WSlwj0s7zhEEb1bpqF7PwYGa1jB5iTn842Pqy+3BC1zVZlXcb2MVZIT
	Dz49qHCz6iJITWAFTZfQhuLD9SbirD8WDpFyMbZP3V5h4G5L5guLuMZcO27yPfZ4KsXxM8n566r
	LEQhi2G/btMyq6v7PJTfWH1AwSTeFWYM+NtuqLurbNXDcvAn/lWabe2PnQ8Q26DlxYAD/58bXzy
	OGvIMKXSDtqIQkS9b5d0xfc+0o6EZmAObjpWjM0cJ8bdAe5OuKMKH8L59QKFnAuGi5my6ENxcPe
	GK85d7pitgDJ7Nb50P8zfBzb0L7GyQxEcOXBY1Isc36PleVvkd+qyiQDV/jWPcSy4r6egA7wDj+
	Y1gB7JZKUTXYFJI7O4qavaFGRcdPuOkzrTceWVKpX3FD6AfGN9EllQVxmxubxgj8H+XX+5EyST/
	cgsWlKnBWkDN4o7WWJKFwkwRUGj2X/+DjvtyRtGOetm1oR+YNW517rjn+aaKANDmRkj2SFQbM3E
	rXnyhTxPlrQ4DOSYcSj7dINOEAAVleRm6lY08AvEwFgr810X1t8JTQiQ=
X-Received: by 2002:a05:6122:1346:b0:5f0:4b46:667 with SMTP id 71dfb90a1353d-5f17eab74e1mr3778383e0c.10.1797269312511;
        Mon, 14 Dec 2026 09:28:32 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f17de72651sm1869484e0c.1.2026.12.14.09.28.31
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:28:32 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 0/3] Broadcast Sink QoS fixes and tests
Date: Mon, 14 Dec 2026 12:28:19 -0500
Message-ID: <20261214172822.1053639-1-luiz.dentz@gmail.com>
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

The maximum transport latency and the retransmissions a Broadcast Source
sets up its BIG with are not sent over the air, so a Broadcast Sink
transport has no meaningful Latency or Retransmissions to report in its
QoS. This omits them and documents it.

It also adds iso-tester tests of a broadcast receiver on an LE only
controller using a static address as identity address, with and without
deferred setup.

Dependencies, kernel ("[PATCH v12 0/3] Bluetooth: Fix discoverable
timeout and broadcast sink QoS"):

 - "Bluetooth: ISO: Report the QoS of a broadcast from its BIGInfo":
   without it the new iso-tester tests time out, as the sockets of the
   receiver are looked up by the public address of the controller.

Luiz Augusto von Dentz (3):
  doc/org.bluez.MediaTransport: Document Broadcast Sink QoS entries
  transport: Omit Latency and Retransmissions of a Broadcast Sink
  iso-tester: Add broadcast receiver static address tests

 doc/org.bluez.MediaTransport.rst |  6 ++++
 profiles/audio/transport.c       | 17 +++++++++-
 tools/iso-tester.c               | 53 ++++++++++++++++++++++++++++++++
 3 files changed, 75 insertions(+), 1 deletion(-)

-- 
2.56.1

