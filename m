Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455287;
	b=Q06XQjNoRQQq4Kg5fJzeJsqWsZjLyPTHxQe1lK/H9Ex2nnt7139FfbnBqEj8fda1X+Yt
	 nhZyp17ByN4+WW72SoD7BMUNzcm5DIBC6dGolLg8n5tm6/ugIqZ9qVH62mrsQb/iUFw2h
	 VSGwHs1/qgzcUori4ligy1NRQG0Z3+WRqWFZdOHzXN5L0KsnyU0m40LMuPwWzy8uVX8Vr
	 WFYeRvsrd/9K+WYCNasZVhpHr+cLcin4wMpn8uWNoUDrMK0tZqpKHZoI9xBOhnfIjyq5s
	 0I9ZJ/ChFcemCEA/xUXK6VC/rFEfPjp6PngKSn8Nx0Bb2Zg8MiDnELlskQhvswunPgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=04fAG9cNpArIeiEEe/LzR8/uw5mhisefIzwUghvOREI=;
	b=iNjfZehjDnSq+22WXUIb13PnzGoh4rUauWfIByap5E2WY+u6f2GdsL5CYPDBLMKb0e/p
	 kCxn5eI8LJ1usK4oiyrYI9D0mzQotMiXbBJ39ywDfeRDrIoEtg+hqCcWzqDtE6GWol5MV
	 v0+yZLQ/Ik7LI11blIF1fvWD2jsJpv53vyviWW7w+vh5EebN2ujYk4w5AZ+MttszL/jFf
	 QPDPie7NApl9L2QqpeRmEWHFmEjyNu1TWaMhsx9ZWqver/M0y/y9Y8g9r1wSrW4Yu+WWC
	 5xvi5M3WX37Bdtib0bLmOuK8j13A2/4j6iHUC4+ImuuS1D4DXSp4xaEq0a7oDuz74bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nB0FbcJ3;
	arc=none smtp.remote-ip=209.85.217.53
Received: from mail-vs1-f53.google.com (mail-vs1-f53.google.com [209.85.217.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C939C606A324
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 21:08:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C939C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nB0FbcJ3
Received: by mail-vs1-f53.google.com with SMTP id ada2fe7eead31-7d2d1b4a83aso668184137.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 13:08:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797455285; x=1798060085; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=04fAG9cNpArIeiEEe/LzR8/uw5mhisefIzwUghvOREI=;
        b=nB0FbcJ399ATXpCmhC/cam/In73dI5hFEp+sK9eAxgUohhBabZWnWNgj0tcA77xHXZ
         DaCLc6NqR4Ag1mNX42IFAplH/JVrUfPyH0vKHmRXnU3BHIYcdSq3P2JFYQT+fEi/QV8w
         dMlItx0C/UkB1tJ7txI9KP3l8u1Cqxm35kZxfhiu2W8EKrIqruo9FrsyEQu2htbPpL6Y
         7G0j7JGywZHrp+SQVSbe4ZTKy/Qcq/Ol2ynCycyQaMkCsVN8E30ts3uhj5umICthkgmb
         OY4irSTlJfr/AQhrdUd5YwapZ4+GmF9+uY2sOmeolk8ZEmPIcNBlqt3OaCdMWZ6svCG5
         7F4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797455285; x=1798060085;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=04fAG9cNpArIeiEEe/LzR8/uw5mhisefIzwUghvOREI=;
        b=tUhpUb9sh8rHZR7FGr3bvUYWW/5gbulFzOYN3QQi8LzKc7O4JISdPuftearfJmlLvw
         PJAxJwlN1SW6XCugh6hSKcej3jxNuqqE4bCKJNqhkA2yeZMM6SF+lJb5kLWXAVNdMzXP
         F42QAmcATeVruJ8874zW2hv6QXP5MP8Z7oxOR0tFnp+gd27McERIDga1SC939sQlJAKY
         /RlKTMq4Dpti7y4EdOfdGsnZ/zkzU8imMCC7hEvkuRfcvBIWtQSYl3Q6zZR1s5v9Ybnd
         VLJIvHXu2wWhZI1+Xbl48+o3bfkvBb0rBNn3GJnBSXIU+bojq7pXuPdL7hC7SkyfEiO0
         Ettw==
X-Gm-Message-State: AB4q+uESEy3XeMrYOwa+WFvqgy18cf+u/2WJKm22b/v+WKiCisWK+nY6
	Gc9xYH79v3dFBDOc9S8Jyu0eqeL34NQRfGsSxeM91Af54QNagPZYOSxtwbY0oeg+
X-Gm-Gg: AZFdTZeFVKWQH+76xooc4pa8KFi9iJstUXlkxOdjxQDM9hqE7aQP0VIB4kWWkxVpsiD
	VZHw8xuhjgdkMns+l97mdMbikuR/TCgWpTtZmV0Jg+pYYg/Z5PX3ILY3+BYotLU4PPiINE/fBGa
	7kN/K2ymqH1UdIVARyfOm/9nIRv1md0eAUHuO75mS59l7VAEoUKv9locqyTMNKJ621qD3yviklv
	gKTuUaNjE+xbRTUN3k49W6WrAbLoBkLXWQz+LzkXdZUlxQAZoAywxxvNH+VI2k2BdzQhPt7lFZV
	e1xy25Uy2cxoMKy+WTVJ5OHEiWNnBpBomWfgqMcpYygHh3aMjvLJTzu2cICgCVt8v0F6Toe+vOA
	Ok0dPPCt6UOhpfcjbWhrpWvvAe3YkeZ0NWstemEQrQwDbvKYM7MPkZbIkzwCbjnJyswh5z/MRu8
	nbujHP37PsNeTTcNvYGCzpLrpFcZTuWqmIXYI97bk7J9CByS25WBf+5tQ+xuGdaqe5K3LMzPali
	DSWG70Co8niY7dwDrE1yp4LmY7nIyoLbUQN9D9HWLRG5rd1ncEoSxrWOXeE5fKQmsmz6NpAgWAs
	mG8ARPs4ogmn/2U9nfE5dMaoQyO6v00EZtRnFrNJctkqyU568BLao8ca2X6qDKIDH0QuONnMpql
	Ywa4KLIlj8fHtxK8WwEzZzeuPRfrxQ0j7mBZv00xsfjA90/fmYI0wECfCwUZmUmidsMHOj29WZp
	k1
X-Received: by 2002:a05:6102:509f:b0:7d2:d194:3de6 with SMTP id ada2fe7eead31-7dbd26107a9mr1565437137.35.1797455285533;
        Wed, 16 Dec 2026 13:08:05 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a17002fd6asm2119325241.1.2026.12.16.13.08.04
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:08:04 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v2 0/3] Bluetooth: Fix discoverable timeout handling
Date: Wed, 16 Dec 2026 16:07:53 -0500
Message-ID: <20261216210756.369575-1-luiz.dentz@gmail.com>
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

Expire timed discoverability when entering suspend. Cancel the timer,
report New Settings and update the controller before pausing it. Leave
general discoverability without a timeout configured across resume.

The companion BlueZ series documents the policy and tests it with
mgmt-tester.

Changes since v1:
 - Patch 2: point Fixes at cba6b758711c, which introduced the cache
   update before the controller acknowledged the write.
 - Patch 3: initialize the discoverable timer at controller allocation.
   Block Set Discoverable during suspend and apply queued changes under
   the request lock. If discovery paused advertising, defer the limited
   privacy address change until advertising resumes.

Luiz Augusto von Dentz (3):
  Bluetooth: hci_sync: Preserve errors enabling legacy advertising
  Bluetooth: hci_sync: Cache legacy advertising data after success
  Bluetooth: MGMT: Expire timed discoverability on suspend

 include/net/bluetooth/hci.h      |   1 +
 include/net/bluetooth/hci_core.h |   4 ++
 net/bluetooth/hci_core.c         |   1 +
 net/bluetooth/hci_sync.c         |  65 +++++++++++------
 net/bluetooth/mgmt.c             | 118 ++++++++++++++++++++++---------
 5 files changed, 132 insertions(+), 57 deletions(-)


base-commit: 9e5794dc5cbaf0469998cc094aa6c567e73c7484
-- 
2.56.1
