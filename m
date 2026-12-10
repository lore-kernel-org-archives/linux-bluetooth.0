Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895046;
	b=A06uTwGqHToaYxDJG3zM9IuYUMfnYlW4jRdGQKdPwZnwjhE3FvVCzYVNPrgV4h3S0AIn
	 GaE3ZEc/1ntXou+FwPGE3kqruTqrfpSERp6p+fcykhv/WdTu/xgbfYszCinqfk+5PZDzC
	 x1btBibf7xqt3O9UTe3lWY0EYq1VmJWUuIaq1/xZF51Xp2GtB2b5MceOlpII+OD0RQmGW
	 haQiPQr59y8F0umPVdlWetwQFDVKctO2kVqQG4Jxb98eyeiH7ViJieTl4nlVMcGSRlsGY
	 BJs7TKzXuKXP4q7HTMiQkSA8sIavDJxKy7e7A5MTVdLGMdTS4PMXsnPKo+xR2SPEGdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895046;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SLYtGUdKspZv9g1u7mZz76HgbDvBM8uNixRvHfHBErw=;
	b=XhxLt1S+VfACzRcpwjrbmcO74xnUwXR1adZKQvV+iLR0UVFOICld8K2nIioBTY0qKmke
	 WXQutk/D1Y0WAfBxgvqwOQOo+Qamqd7HH1YBWF3gFAdqqN/gXwZpROAoUScjY7KzBd/mz
	 yXaD/9YsUQr2MhCDi1QCzGGkoH3M+nbESDYHmool/T0Vl7JDFGIeynuoVCJlFikXbvUy6
	 hf+lx0z50i0iqkHm5N7lQ15Mu1Ygp2+Co8+4+u/5Y/sBuhZwEcQG6TR8QoNaN/8vhg0xf
	 QSollIAIT8WbyX9p8Aif2diBR0VmA/wNhn6uGaSw6DziDOKJ3TevWQzKw81HphlW49Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=h4L4vurB;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35CEA606A33B
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 09:30:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35CEA606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=h4L4vurB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796895043;
	bh=/cTvxVRrWRyYUmY7GaROkullmKne2zPqzjC1NL8YFo4=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=h4L4vurBQzNCrqklOYMvJhYnz+ARObkokUgL7CWeujioimTaDKDxL+Y+ks3x7rWZd
	 D2Ch18M/HWQs1+kHU4l7CL5aH+s2kqNz4TV04VtSdU9a7M7APU3eVIq+XWlHYX01gY
	 Fiia1kKq7CL05UdzjRbnl25CS322dlp2VrfcU/2RvLhb1/TmtxtDm2rEXeUwxz1A3o
	 YOfC15JdRReM79zVNatyKwdxZC6DGC5gOPJtMCIgRKpfPMSu1QN2B5wcsxP1UeEEmW
	 /U2ZpINiuTV4tqKx6cTz6AVc336g5U4v6mpzseURjWcmKhiDGTre2W3DcoHkEnPnvs
	 nRsYgaqbT5V4Q==
Received: from fdanis-ThinkPad-X1.. (unknown [100.64.1.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: fdanis)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 687A917E0C81
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 10:30:43 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Danis?= <frederic.danis@collabora.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v7 5/5] client/btpclient: Suppress duplicate BTP security-level events
Date: Thu, 10 Dec 2026 10:30:36 +0100
Message-ID: <20261210093036.2403214-6-frederic.danis@collabora.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210093036.2403214-1-frederic.danis@collabora.com>
References: <20261210093036.2403214-1-frederic.danis@collabora.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

SecurityLevel and EncryptionType can change together for a single
security transition, and btp_gap_device_found_ev() can also replay an
already-reported level on an RSSI update, so the same BTP level could
be sent more than once for a single transition.

Track the last BTP security level reported per device and skip
resending an unchanged value. Reset the cached level on disconnect and
whenever GAP (re-)registers, so a reconnect or a new registration
still gets a fresh replay.

Assisted-by: Claude:claude-sonnet-5
---
v5->v6: New in v6.

 client/btpclient/btpclient.h |  1 +
 client/btpclient/gap.c       | 13 +++++++++++++
 2 files changed, 14 insertions(+)

diff --git a/client/btpclient/btpclient.h b/client/btpclient/btpclient.h
index 54f44ae9a..4de9775a2 100644
--- a/client/btpclient/btpclient.h
+++ b/client/btpclient/btpclient.h
@@ -30,6 +30,7 @@ struct btp_device {
 	struct l_dbus_proxy *proxy;
 	uint8_t address_type;
 	bdaddr_t address;
+	uint8_t sec_level;
 	struct l_queue *services;
 	struct l_queue *characteristics;
 	struct l_queue *descriptors;
diff --git a/client/btpclient/gap.c b/client/btpclient/gap.c
index 914b3da7f..a5a52316c 100644
--- a/client/btpclient/gap.c
+++ b/client/btpclient/gap.c
@@ -1824,6 +1824,12 @@ static void reg_def_req_default_agent_reply(struct l_dbus_proxy *proxy,
 							entry = entry->next) {
 			struct btp_device *device = entry->data;
 
+			/* Force the cached security level to be resent on
+			 * (re-)registration, even if it was already reported
+			 * to a previous GAP registration.
+			 */
+			device->sec_level = 0;
+
 			btp_gap_device_found_ev(device->proxy);
 		}
 	}
@@ -2450,6 +2456,11 @@ static void btp_security_level_changed_ev(struct l_dbus_proxy *proxy)
 		return;
 	}
 
+	if (device->sec_level == ev.sec_level)
+		return;
+
+	device->sec_level = ev.sec_level;
+
 	btp_send(btp, BTP_GAP_SERVICE, BTP_EV_GAP_SEC_LEVEL_CHANGED,
 					adapter->index, sizeof(ev), &ev);
 }
@@ -2617,6 +2628,8 @@ static void btp_gap_device_connection_ev(struct l_dbus_proxy *proxy,
 	} else {
 		struct btp_gap_device_disconnected_ev ev;
 
+		device->sec_level = 0;
+
 		str2ba(str_addr, &ev.address);
 		ev.address_type = address_type;
 
-- 
2.43.0

