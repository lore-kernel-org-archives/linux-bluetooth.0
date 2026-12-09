Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849896;
	b=C0n/KJ6JStAzwg3OT+EiynpOr4qmQy79Nd0wNrkzNq4SB7GjlOWfM0KglauByQU7isAF
	 6DAWBHzwFwL6ucQu5lpdTU0uL/bqid+AHqBnb1vqN4hn/hUQ7b5bxDVsR14VmAQyCw55R
	 5fCayqMXfU7CmVCD9ryvdtod4DGASwAmH/gRaoFO/FcMwpLoqq9BFqegaM1kV8jUHC19o
	 CODody25iMMU4a363z2c3gknrlSnrvLr/39SRqj1Y2KXAGOChIsTeaC76Ew02IpOF4tuB
	 PpY4l8HQDWgUHNUJ9vos1wbJ7Xfqy3aOvFr84KJ4maKOK0dVLsxh3z1Zk9WNSeMw18A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vgj6veD6MCF1wvd2TIqpHVFiJV5G4W4Iufcq1UYgsME=;
	b=j8o7vuoD9kKwaOucmwprh9obPKfMhpd8yCyRYMxpM0blyehqjrPqttGZpfOlPSp3ysQg
	 NJG1HhrldShoocgW6KT3+XGlHN2LixLwEEbl6s9WgvT4b9uuvQx1xAXCDS8A+dGLV1wya
	 jcJcXgczUw5voNsWYEtbnEL3TM2hPXPTaT4NGIeIO6dpuqkZnn0YwmuxcgYU8jDy0hX7Q
	 D/RWZVypgEwlpR4Z3cr0oOXp2cdmKooKeniC20c8XaH77ZF2TQFUHkfAtTzpOOo/QoM9T
	 lVoeNZBW5AsERYqAzmyAKO1KyKFqs7zgaxtms0CQHxMErRbqg7VHgzsas/dKzZooThw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ok4JGbD8;
	arc=none smtp.remote-ip=209.85.217.46
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34FB4606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 20:58:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34FB4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ok4JGbD8
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7db1ef651e3so819298137.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 12:58:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849895; x=1797454695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vgj6veD6MCF1wvd2TIqpHVFiJV5G4W4Iufcq1UYgsME=;
        b=Ok4JGbD8VwbGhPK25VJ/FKmbI9QkWsMfCn6xviQmo0PltLxdCPRu2UFwSt3o8wItE8
         fHjrf35kRdEESVQlV8J0bVUjEjitLGhs8CSVae0mB60E08Td6cfokNQxCqTlpjU8cTLu
         CIT4GKXbrnfy8CYtqZV+dK98BxSWXQ5yQiSIuuqf1euOaKn94JDDfaGOmEZAMUPAJuSZ
         n+S+7Goow6ta8O6sGzPPRCIBexNDZM4rpZDwzbcJQz0H2ImGKUE+fOITj+f1GcPkHfDu
         06Nr8gpc4QqlkE78swn7COF8NSXpGUW5Tmywu5JTexeZDX41iuLZtlJY3+qPMU4ZX2AO
         Zigw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849895; x=1797454695;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vgj6veD6MCF1wvd2TIqpHVFiJV5G4W4Iufcq1UYgsME=;
        b=myhhsCvE+3MkIAhhU5Syy5IDRcEcN9pLf7Bdp0jd+Z+CUMCufNbDU8FFQZg0EVFxtL
         CZvyroGo3xtsM0im/BCSrDUjXzJM8K8LJbygwZE/ckzfLYDPmInF+yPcJS44KZzSsYyY
         GxvCuybCpJ+Hq31fO8SUWYe6xHlce7oMH4SRWi1rvrhY1TcuhN9s2mUo9CJ32KUo05Gs
         yLIXNpWtsdUv9uNd9SIcunj6gOQjjqZxZ+5YZfMygl7RyAnfAbsyMtsmH3AsTDFTe8nr
         hBWKa51Q3pqifXby8xpeISnkfvg0J9tJJIZgd5g2U+tLvVu9qGp1uG0vzQcB1dd7g+Jn
         FEXA==
X-Gm-Message-State: AB4q+uFG2Az+BTPO3pQZ5pBPyyj6PYtx6KXa1PqLHWhIGVkolCi2jYnq
	rpTDbOAjQs8WB1yP2qkYb5JGvI6Od+q4duuOvJt6wSRG3QfwUYSB7lo6x2nREQ==
X-Gm-Gg: AZFdTZfc/9+ZNdOzBwoNlvtf0AKxE3JyDYcQKfJ79AcG5NeJBrLt8zzNWi2ZVzlYt/4
	GGiApciDsD29hG08+IYdD2rB+IN5cptViAUOnWy2BrNZOBQjATY+sDvu+F2dq0L18nTlT/eQwfz
	qk+KwO108YafXt+/5hGoE+Atia45yhLxKj8JVOBmsebgdQGanKZ+/yuhXqcVZ456N6PxAWAT32a
	dQR63C96wU5ofp44yqewqGr5Mplfaf4MyIib6IDQ9mgFbP5laA0VVKH01OBYuYaC3UIOmgAz8zy
	k5sgazpULx7coqMH72FY1lxHZltcAWDBPEmqswKx5gkXigEer4d7V2kjuWi695zVoE5r6PJNw1v
	qWFSUP9GuatHkTLurSyzUUP+Z2UumHPmQ4cQ6iXgZHHxda8GVxYVo9iSMKHFuhbWGZIq9p+OhwJ
	KZhLJ4/Xron4PUVjVvrh2rwg7ZMIpiGzYON5m5rrczTkpyhTopZht+sTfjklFWGyeyLPKwNsfTq
	fjarlhVFAzRpKVr/0uzO4+yVUbGZWndxKPTKJYLkFJQ/wgyHQmkd+dxQVThrDEDws3AIlQPqVoF
	hjXkfwFlfqi58buGflSLPO9NK/3rGqXBCU/2TRnU5pCJBIH5DZ2SrlAE2vuCEdVg2H5C/GC58uV
	vTKbGiTtEucmW4BqEHP2xX/g4sQZc7hdAzLjatZAalJYP2qR7N7daDgSx1s8s43HogHuLTac1qt
	QR
X-Received: by 2002:a05:6102:54a6:b0:7db:19e5:ca0c with SMTP id ada2fe7eead31-7db4902df1emr1938634137.28.1796849895005;
        Wed, 09 Dec 2026 12:58:15 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a11031848bsm1117620241.12.2026.12.09.12.58.13
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:58:14 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v2 0/3] Bluetooth: Fix discoverable timeout and broadcast sink QoS
Date: Wed,  9 Dec 2026 15:58:02 -0500
Message-ID: <20261209205805.3324074-1-luiz.dentz@gmail.com>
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

This fixes the discoverable timeout leaving Inquiry Scan enabled, and a
broadcast sink reporting the QoS its socket was set up with rather than
the one of the broadcast, e.g. a 40 octets SDU and a receive MTU of 0
for a 48_4_2 broadcast sending 120 octets SDUs.

They were found, and are covered, by the BlueZ functional tests
test_gap_discoverable_timeout and
test_bap_broadcast_ac13_transport_acquire.

Changes since v1:
 - Drop unrelated devicetree changes included by mistake in patch 1.
 - Add patches 2 and 3, fixing the QoS reported by a broadcast sink.

Luiz Augusto von Dentz (3):
  Bluetooth: MGMT: Fix discoverable timeout not disabling Inquiry Scan
  Bluetooth: ISO: Fix BIS receive QoS overwritten by the listener's
  Bluetooth: ISO: Report the QoS of a broadcast from its BIGInfo

 net/bluetooth/hci_event.c | 18 +++++++++++-------
 net/bluetooth/iso.c       | 30 +++++++++++++++++++++++++++++-
 net/bluetooth/mgmt.c      |  7 +++++--
 3 files changed, 45 insertions(+), 10 deletions(-)

-- 
2.56.1

