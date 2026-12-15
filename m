Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319744;
	b=pZ0kyc0AoKd8on7DI0GuUTRSKbkNgFh4xjcUItnYw7kNotzYAnce8o39poodfTYrsJwS
	 dvAe20rdkro+zheW2QK2xxLWx6zjPNc2RR0ON1K8PAVR9A9tjrmqFCM0eKgTLaCjOQBa/
	 kMN/eX75m1BenClGrGtt4QInkuN7k5gX1VC/bjNUfU/ekmmsMhRwEhn+DAvsjdw+9sHZb
	 QmNe0FYNbibNwMtvY/y3PvphvNt5ky76yEe2cvg44KiZBzRjrmHSUhpqHv+u656UydJf5
	 tKUTmiIm8q84PleZYzmHEgKH8e7Vu1A7+CzRfXIRv0vMcH7z+qHoCVF+VUfq6I3MBMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319744;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wKZLRmbJ4vmFLEK4bxeMXmlwR+b7e5lN5rN+le8nxgQ=;
	b=Q3Y6DgCfWDyPkQUcxTk9xnSUO3PEbrWUfHhvt5sSbqMEZgRBcT2XkarQSC7rYVbL1XFA
	 tvbJDhnqvNixIc2B7ZR/weXWEDXXX/5cLDDIcjwqFjLBXCb3rjK7NOvexOfazWv6WgUdy
	 Jmv80XPAL8dJeG/IeasMdoeVQ5h61GPBn4RVXAmP8qjPEt+x+h8OHuCv4DXVD6cFUFcWP
	 KXxZ3CTfXVxlVJ6u/Mff9w0DkQzI3f0uQJe3HFriG1dlP2v8m0iyl1VdaoY2RAK0Pn6tF
	 Hp20EuEa0q8S5tBjxEhQapMxoCZGh0Qdh0etbrjCZgcihIte31F0eqPR7xmf3hkor6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="dZmuB/PA";
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50720606A31F
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 07:29:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50720606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=dZmuB/PA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797319741;
	bh=UZ32O5jvEuU1+1NhkXL+XtUrwayuvZyvNfND9Huq7s4=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=dZmuB/PA63kcOm0mkCpVryZtrDB7/kJPvsg9w902BeKgnfQCDiBYVCS2yXOWhYG3M
	 KMOelNwbAHGLOH9oIBcAqcvw6TL+v0bn7BQV0j9Gu/ZZIa9RSBgmJGfZXQVLE+tFzm
	 aiVXuVQ3FQyKQoBXmazAIXZsHiGSwNUnzTqbwIgvR5jR6hlwa2OnMXkaZUCBZbAGZV
	 uUCqtw3bSJTDaJhwTW5ZVEMLn+jcWGcYwT1qoj3NTPKuTcBZ9/bARZrERXS5Rp3bCL
	 j0AoRVWGGi7eNUVl8gsi1tpfadHPJ4mVz5PixDjWk0JrWaHcZUGLyUarwWawlyo8Fi
	 7tKLiPjyfAuIg==
Received: from fdanis-ThinkPad-X1.. (unknown [100.64.1.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: fdanis)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 4494717E034F
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 08:29:01 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Danis?= <frederic.danis@collabora.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v8 1/5] device: Provide Security Level props when kernel supports them
Date: Tue, 15 Dec 2026 08:28:45 +0100
Message-ID: <20261215072849.2932468-2-frederic.danis@collabora.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215072849.2932468-1-frederic.danis@collabora.com>
References: <20261215072849.2932468-1-frederic.danis@collabora.com>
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

