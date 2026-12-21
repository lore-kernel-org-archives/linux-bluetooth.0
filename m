Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870110;
	b=VSo3DU/jQ9Ix0SfvJIjuowL2Yi+kZavwYCMttMszhgcS1J1UgJ8hJgYpwWOyPwp9G8tX
	 x1rEeLpmfZ2R02a7IXs0Zyj96KeOZIkj7UkRGpJxk5IDxp2tssjejHCej0NyLGTKbRffP
	 Buo+8AjL35f1T/TNT4eK3HPWOXClOgyroOH7qlQEONVs0jWXSvZwHnW4CPwYdVol5SQYM
	 z0Jcktm6ydsD/E6uCMYGdv4Vi7V6faIgVYWcIOOvO3AZJjlAdxBhP08qRrIanzgGb+NPK
	 NTPASUS+KOpnR8dQYXMui8/UyO5PMTYCLh6XZUJmv/gxEwoDuRoBT3FyERY5u+9Z+eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870110;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wKZLRmbJ4vmFLEK4bxeMXmlwR+b7e5lN5rN+le8nxgQ=;
	b=oStjiU3x5dd3d2juO1OaUsGrvFxrI2PVSnlE8mJc9CqmyCm+x0my02H1TFotQuomV29N
	 rC11KDzfc+mWmbr5RztvnKI4g1+xOQQzLg7doxTRLaS2Ce/qdED4EQeAVFM/at3XhsAP7
	 1o5cZwOmJwZBeEw2vzcoRFs/03qXYbkZGmCizZ6FE93Ckv0CXhX/b6FYfGN3CWmZJPmvr
	 5NdeVi73+vw055Uj0VUTXJS8Hj/ebm6YeTKuIVyNGOaIAP2Ha6p+wnHYMZghEtEqS6rho
	 6yn5mwGxFG6yOkYBHypmuYMRchYW9HUg6hKxU5XJRQL/7ykMo/bSu/CX7KgO1vu8Tqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=i8O0pJmA;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 614F6606A33C
	for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 16:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 614F6606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=i8O0pJmA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797870108;
	bh=UZ32O5jvEuU1+1NhkXL+XtUrwayuvZyvNfND9Huq7s4=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=i8O0pJmAK8T/XcPnBkeZE1Ytr0Uy1tF0fJ9WWSQZpi/aSgHbG8lZ49VRT0sl/AJxx
	 shX9hIJ9yiah3lZjCF8PvMKjIhrWCyTkMnEpsSZKuj/k9W75jpP1cXMSadciCo9lMW
	 1/HMTGQvGotlRfmzaGGyegbRUxK07YFmAzQcPncLhPqv3a/wyzq7xrgC0WqbPHZzm5
	 mQIuASxiDBtmGOQ7OLdfZzQa8BOix2TbrxklCNEkLtc7iweUybvVxqEirtM/IxdnZl
	 nJ4vbRUv8hSm1Nvu4lkyqv5eOsc0ZhGLygNQmSYeyg0KAnch90wGnZ+cNIWVA/KmWA
	 mFMu8J/PfCPcQ==
Received: from fdanis-ThinkPad-X1.. (unknown [100.64.1.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: fdanis)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id E2B8A17E0311
	for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 17:21:47 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Danis?= <frederic.danis@collabora.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v9 1/5] device: Provide Security Level props when kernel supports them
Date: Mon, 21 Dec 2026 17:21:37 +0100
Message-ID: <20261221162142.1373440-2-frederic.danis@collabora.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221162142.1373440-1-frederic.danis@collabora.com>
References: <20261221162142.1373440-1-frederic.danis@collabora.com>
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
index b1ce32523..c3b174229 100644
--- a/src/adapter.c
+++ b/src/adapter.c
@@ -11489,6 +11489,10 @@ static void read_commands_complete(uint8_t status, uint16_t length,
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
index 2d385ed04..9b4ea62b6 100644
--- a/src/device.c
+++ b/src/device.c
@@ -3798,6 +3798,13 @@ static gboolean dev_get_encryption_type(const GDBusPropertyTable *property,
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
@@ -3843,9 +3850,11 @@ static const GDBusPropertyTable device_properties[] = {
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

