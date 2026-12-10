Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895044;
	b=5Byo8w+Yp4MfAClKreJFt6E9E8BPzeu+MealRzYIrDXIJZR2T2/O+UcY04gi1N9RcWRT
	 7RmwfhErC/iQTpuWOuWoyZfHcQBTiqqhJr97yapJ8JR3GRKJuHh2DiY3O3wNcrArjozRr
	 qHedOLe7N7IZyxKNGsQh/DuntqF1q9IFHKfbvSR3rgXVtKU1ErLA77Ha2GpDQT+T0GDpm
	 oZNLvTyDgkIPoDwbGnNphkML+TGaTFA2GWg6QMh/CYDOkDL8Tt8HewlZoupvj7kMUJCyv
	 5lANnyZFS/5CWsJrZmP1bIF6UoFx7DSoym81ddHopWy2MYElUey9o68xIbs3KWbpxfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895044;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=eXuhYZxx+5YsTotrQuGU1JcH7WEjnfY+lXFfUYTKT4A=;
	b=XJzIcggyr7AW1M/qk21tccdUddJnBMTel4r6kLEfcmjuTz4SvhXvr9qdUhNSfxM4vWEG
	 5waXQuNztkknhJUo1ERpmDyyoKWjw3rJAPaHB5kHX2Rg7QIkZqk0ixtjNDopct843wIwD
	 ECRPIaAsw9IRHCkACrCKqIhBEkNAWs1KfvMBliq3z+jpf2ApXiUGN5sKZkwf/XBj+wx3r
	 C1sZR/1xQ2zp9HcgEXFzQ+zRadk+m8wD3piLkE1sFWRcPBjhIQP+fmnm3RU/SGgo7VZeH
	 G6HDl2HqUGXS+pQYE6wTn2lQu00OuZH6n7o97kJHvrp5Zv7FnlUQgTBFzILFawpr31A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=OyB3E9CB;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1FAC606A323
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 09:30:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1FAC606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=OyB3E9CB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796895042;
	bh=mxLe3tlvZ8NgXeZqoGaFkXulpfvgn+ZYt9cCTxxnVHg=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=OyB3E9CBP3sDCmMz5N0NmsXRPEA/22JyCE3o4i2VHwkHjjX7zgK2ZNUpx0TsZ4bz2
	 Wxyf4HRLfr6wIPA1wlN4ZJcLHsD4HQ5Chdvk2+J7TUQDgUhLJwjjKBqNk1El6nmtNG
	 F8ZwpHOZNIUHXWMrEb9K2yku1L3TKDc1hlvWLOLEGBNsrhb/hJyo07MBn3fCBKN/Oc
	 CZyOnn0a6XwqEw3VDP0qbEdhlhDKdS27EvFdB1FfQ9eTZnaWAKp7HXXdlKSLWqq1/n
	 jgUcWHf6gdG1wGt8icqp0AiLyXrwlSG5RnOGwBCDu8dxHLLikh+ROZCmW2p8WfEpQl
	 UwMlvli9qskIA==
Received: from fdanis-ThinkPad-X1.. (unknown [100.64.1.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: fdanis)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 7700D17E0192
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 10:30:42 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Danis?= <frederic.danis@collabora.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v7 1/5] device: Provide Security Level props when kernel supports them
Date: Thu, 10 Dec 2026 10:30:32 +0100
Message-ID: <20261210093036.2403214-2-frederic.danis@collabora.com>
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

The SecurityLevel and EncryptionType properties should be available in
org.bluez.Device only when kernel supports MGMT_EV_SECURITY_LEVEL_CHANGED
events.
This allows applications to check those properties when they are
meaningful.
---
v1->v2: Retitled from "device: Provide Security Level related props when
  supported by kernel" (subject line was exceeding the mailing list's
  80-character limit with the series prefix).

 src/adapter.c |  4 ++++
 src/adapter.h |  1 +
 src/device.c  | 13 +++++++++++--
 3 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/src/adapter.c b/src/adapter.c
index 39f51e473..58108dd7c 100644
--- a/src/adapter.c
+++ b/src/adapter.c
@@ -11456,6 +11456,10 @@ static void read_commands_complete(uint8_t status, uint16_t length,
 			DBG("kernel supports suspend/resume events");
 			kernel_features |= KERNEL_HAS_RESUME_EVT;
 			break;
+		case MGMT_EV_SECURITY_LEVEL_CHANGED:
+			DBG("kernel supports security level events");
+			kernel_features |= KERNEL_HAS_SECURITY_LEVEL_EVT;
+			break;
 		}
 	}
 }
diff --git a/src/adapter.h b/src/adapter.h
index 63016c8e1..74e866108 100644
--- a/src/adapter.h
+++ b/src/adapter.h
@@ -294,6 +294,7 @@ enum kernel_features {
 	KERNEL_HAS_RESUME_EVT		= 1 << 4,
 	KERNEL_HAS_EXT_ADV_ADD_CMDS	= 1 << 5,
 	KERNEL_HAS_CONTROLLER_CAP_CMD	= 1 << 6,
+	KERNEL_HAS_SECURITY_LEVEL_EVT	= 1 << 7,
 };
 
 bool btd_has_kernel_features(uint32_t feature);
diff --git a/src/device.c b/src/device.c
index 08a921cef..b16657da9 100644
--- a/src/device.c
+++ b/src/device.c
@@ -3795,6 +3795,13 @@ static gboolean dev_get_encryption_type(const GDBusPropertyTable *property,
 	return TRUE;
 }
 
+static gboolean
+dev_security_level_exists(const GDBusPropertyTable *property,
+						void *data)
+{
+	return btd_has_kernel_features(KERNEL_HAS_SECURITY_LEVEL_EVT);
+}
+
 static const GDBusPropertyTable device_properties[] = {
 	{ "Address", "s", dev_property_get_address },
 	{ "AddressType", "s", property_get_address_type },
@@ -3840,9 +3847,11 @@ static const GDBusPropertyTable device_properties[] = {
 				dev_property_set_prefer_bearer,
 				dev_property_prefer_bearer_exists,
 				G_DBUS_PROPERTY_FLAG_EXPERIMENTAL },
-	{ "SecurityLevel", "y", dev_get_security_level, NULL, NULL,
+	{ "SecurityLevel", "y", dev_get_security_level, NULL,
+				dev_security_level_exists,
 				G_DBUS_PROPERTY_FLAG_EXPERIMENTAL },
-	{ "EncryptionType", "y", dev_get_encryption_type, NULL, NULL,
+	{ "EncryptionType", "y", dev_get_encryption_type, NULL,
+				dev_security_level_exists,
 				G_DBUS_PROPERTY_FLAG_EXPERIMENTAL },
 	{ }
 };
-- 
2.43.0

