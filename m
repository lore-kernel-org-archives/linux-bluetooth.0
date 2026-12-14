Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276340;
	b=JOT9qKvIOKGAjm44eGaL3lBMUpEYJhzAkpUWoO+ggufmCoG3f7f5U91IQerpzmXzFAhW
	 vVODmWoipQR8w0pkJZKZyJ4tN93eojf5GcyRqN1XjxDQY6tnpIgLRAwV2QpOgULULEXAw
	 HaufnocvBTxiSKC5vRF0gLOu3GpM5NgpDUuitVrzSKNIzfrISztKKcr3aLHwzAwQkwzII
	 6YR0fr23pYMPxL9KfDieP9jaZzi/sBCqf9FieWIofckta4v0F9fnQ2tcwNeR7Gz4WRB5E
	 jVnIWhpBwFx6QIVFKcD4BOx7w91fPg7FR6FZG5YAsD/czfsZMEzxjPKiKldyeL4iNIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JLoyRZMgThl1onNjOgNzbKibtATp/EpUu7NedM208IY=;
	b=1dO6tshYspBLERdEhuzG1eSj5Q/4MuGawo1p4JnI3Am4wiO5xYazoipk+vD5QiBQS+f6
	 fpmC6/Q4Igl9iZI6Wy/e2s/B05talajwE68c61cPE4kYDWGFwNbo4ERs0saFIMwvS7HEf
	 87/TlLCnWziyMCBfMOmsEDFOsXvCxMbIkx5poE5O262rJqStIPEwnJD3Do+dUWu4LkLtR
	 jximrnEQnD9gCZj7sWoQIiWJZTspl3xxsNO8cFxTlZjsDn0sRzE9Y+IsfqGy1Mh0D8FCG
	 irZIMNROMKuhEcWgnUUM6u8FZqL8/AvxxLtiK9nFhY54LWAf8BQJeX+jUi9e6uyLSng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ESxRkBsF;
	arc=none smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5348B606A322
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 19:25:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5348B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ESxRkBsF
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f0390b0faeso1695378e0c.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 11:25:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276339; x=1797881139; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JLoyRZMgThl1onNjOgNzbKibtATp/EpUu7NedM208IY=;
        b=ESxRkBsFiu8lcVBYMPT3iv1gJAJZ5mma3jHBN9GP8JDLBxMadS/zk35uL2F8UxCxFF
         Rly+JjVrdWnWGKCb0ZGRvpk3srVnEKqeEQD9yg2sUxe7rfbixBe21Kq0rzJIuchs8gX8
         f0TaWXfL1f+CdWHVtyuRIlsPAgVvojt9Azf+AvCZ7ve+zVpHcOzcDL5rk9Wu3y3u16Lb
         KdzAcxlZ4CmAt3j+wc1UoM9/R/KxhTLbQ+Px4dZgoAnI1TAya4IhOlZszpSVcw8nED7V
         4xrOi9YDZRLqdscTOLlbMlw2wp+3amNcZzcdpaGF+iVYKRCtTyJwTHbuvIH9B08rC/N+
         jjSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276339; x=1797881139;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JLoyRZMgThl1onNjOgNzbKibtATp/EpUu7NedM208IY=;
        b=SLhUBWUuYvt994mK4CfkCNT4gkJPOnSiURprj4azGxiQDQhTbCrNpzKhXx+PHCe1NP
         dCKevYVbMtcSCkt2DML+YZ3bEQ1RFsShiS8AYoZ5oOrb5ZZ6QM+SlMOUyw0DvtaITfZ0
         XSUm+6fHRS/5z1WfzEaUkuLmF1aReFz6X1AtG6/Tx7rZjO1/vsO1TWefMQIfaz2bOn7h
         s0oQhyDXsr4r+kF6XdCIC8P100q6bCUjlwV84IKXz2a4YhAS1mng5Pha4ev6AhDMiAfu
         OnAUMAvFO+5F6LuuxwM8o2gNrQZowvfAmX/6IxGmznGU5UfzrBiCsoYTENeWvJj9CVbt
         nMKA==
X-Gm-Message-State: AB4q+uEEYoZjc863UBFe9T5QBhQyiPSE2TKZQCp/pJ3nyk/35ySmkhYg
	GMQ90DDkz45v2ULMqPznbx+C34T0gfrxcGCaw+8IjsD8ms+XuhU/BaMZKCXUjwyG
X-Gm-Gg: AZFdTZdpzS09wY69AzbqRW+gSosYn7ayk7/ExpyuKAmMdZfvuKt3rp8nW6zfwhXxZzb
	U0c5KQpZU2crim5GhKZ8ns5B3Zh2TFi2dd9wqRB3BMI83kQNadJWsmYhhCA3W4VCk/+dYnTVxd5
	YuvP6/bEJCK5/azkYGQBquKfACcIeMtxEDff+qW6EkdOWR7hJZtyKi/8+Fbc+Ka4F+3VMGJVJP9
	2eQlv3Zu5SS6G+RJgS49KUgbjUTWXBwfyJgKGKm3FhNBMkPqzRdqdDVs40q1wADpmxjHSwQMZqb
	Grwr+ARZgAsbm2XlVjAhgVuYiWcoVWLSdhRNzGzpOo1YeX349aTWQ1E+UOI72SFx1lOuLdjYLyc
	LUEvnIGwm6wrqXq/j7oEyHtUpFcEmZz+Y0EU2x1HT8CurEa7kBpOf1gN5Gonzj87krEekr9Hk8T
	RbhgKIspxj4IVFCYVGfrmxT9RHe7xkaAPtvkO6qMboXd3m/Hm50QVpHcsNyYvhkTUh3IELAvwch
	z2EGup+cvpfd24kzs0UItUlud+FVwKATjSy2fPFL8sniJULAa822RQS24j/g4tHlRYMZoWJBB6n
	pi7UgsnDHe+fUKa6Ofe/B4BeRGCRAzMPsSXvCe+sMRDJYtEVM6psV6EESPjmr7qbIOFQNRV5LHx
	OfOgvI/E0yeLTtgjr9mMaWc7yqrJJ3rabgN7m1k1TLIYMzen4E00Ii9I=
X-Received: by 2002:a05:6122:130e:b0:5f0:46f8:57de with SMTP id 71dfb90a1353d-5f17eaab73amr4222227e0c.14.1797276339310;
        Mon, 14 Dec 2026 11:25:39 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f17df326f9sm2109327e0c.3.2026.12.14.11.25.38
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:25:38 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 2/4] transport: Omit Latency and Retransmissions of a Broadcast Sink
Date: Mon, 14 Dec 2026 14:25:25 -0500
Message-ID: <20261214192527.1170503-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214192527.1170503-1-luiz.dentz@gmail.com>
References: <20261214192527.1170503-1-luiz.dentz@gmail.com>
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

The QoS of a Broadcast Sink transport reported a Latency and
Retransmissions, which are the defaults its PA sync socket was set up
with, or 0, as the ones of the Broadcast Source are not sent over the
air.

Omit them from the QoS of a Broadcast Sink.

Assisted-by: OpenCode:claude-opus-5.5
---
 profiles/audio/transport.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/profiles/audio/transport.c b/profiles/audio/transport.c
index 77bc5929d358..ef6ad1bacf86 100644
--- a/profiles/audio/transport.c
+++ b/profiles/audio/transport.c
@@ -1346,6 +1346,14 @@ static void append_io_qos(DBusMessageIter *dict, struct bt_bap_io_qos *qos)
 	dict_append_entry(dict, "Retransmissions", DBUS_TYPE_BYTE, &qos->rtn);
 }
 
+static void append_bcast_sink_io_qos(DBusMessageIter *dict,
+					struct bt_bap_io_qos *qos)
+{
+	dict_append_entry(dict, "Interval", DBUS_TYPE_UINT32, &qos->interval);
+	dict_append_entry(dict, "SDU", DBUS_TYPE_UINT16, &qos->sdu);
+	dict_append_entry(dict, "PHY", DBUS_TYPE_BYTE, &qos->phys);
+}
+
 static gboolean get_ucast_qos(const GDBusPropertyTable *property,
 					DBusMessageIter *iter, void *data)
 {
@@ -1695,7 +1703,14 @@ static gboolean get_bcast_qos(const GDBusPropertyTable *property,
 	dict_append_entry(&dict, "PresentationDelay", DBUS_TYPE_UINT32,
 					&bap->qos.bcast.delay);
 
-	append_io_qos(&dict, &bap->qos.bcast.io_qos);
+	/* The retransmissions and maximum transport latency a Broadcast
+	 * Source sets up its BIG with are not sent over the air.
+	 */
+	if (!strcmp(media_endpoint_get_uuid(transport->endpoint),
+						BAA_SERVICE_UUID))
+		append_bcast_sink_io_qos(&dict, &bap->qos.bcast.io_qos);
+	else
+		append_io_qos(&dict, &bap->qos.bcast.io_qos);
 
 	dbus_message_iter_close_container(iter, &dict);
 
-- 
2.56.1

