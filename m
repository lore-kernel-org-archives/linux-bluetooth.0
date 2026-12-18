Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797594876;
	b=xlXSJ6U3lsrYs4Ytwoy5n4s9s47EMY6WLK0TGZyRj/N1tBJUJunhf7iG7AAVeGidi1HG
	 ELpi5DX14yRfIW+rIIkRsClRbMqeW7jthvCFh4DC8eHbiRSbIWHc+97POmJoBF93DlSKd
	 eTSuTx9rV8gJDqkiC1pJ7A4/Zt2CTxnJEMEHfEEDBzeq0JSY25bto7g9+C7ctavcQnxaw
	 9RefxVqDK+9Hgnp2ObG/FXQSKdFzDT/ncQnhvfzE9ebiWlDsV+p/nF06KQK1oQJrF9WgO
	 47FI0I30ySww59NQiODxyOS7NqNP3/DIdC4V0aEGoCJjY4QiOPu9sy17z8pTJ9Wk+jw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594876;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UcLTsuhlw2avGEbxxfSI/CRE1hEXHwazZJ9EFnzYL70=;
	b=13ier7UxSU6HW/ptxVeLxGCOdGH+V9d0q4vMOyFvwoQqaFJdDvScKLx3ZOWAG+rNb5ly
	 /MgnWeheXto4pocgFPOk0TEk/vReJQRwD6XXDSd2Q3Xdf7AOoXkbK/Eu+T5V9vEHd1pIt
	 Be49dAyHieWYI2hC1ZK9fvquK7e2j43ovtJ5YAf0xYpQKoHMfn8SgME1lrUbVWvmbiFvR
	 tlouZoS/o6WQOEerkB7/d6+zm0Yx0CIr/H5elU0sCxs76AQR2u33pSnCdL+pXO5wpVOC9
	 oWB/1ZDB3SGMhcAycKyGWrO/VTsQ7jXbBYftgOfoESjFyXkkv4oT9vwwDyqCqZB85sA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e6nofXdC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38CF5606A331
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 11:54:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e6nofXdC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797594875;
	b=qvuiAE4G41b+O99JCSVqba7ZdZ8k9DqZPoZbyj4xMFi1izNzquzCsBku6iMFnuw37jTI
	 wtLZi8AwiwuNcaGgdw8JfvvEPy6XYiDeRs40F1w6AA/vhWKVCDS+wqug3cKUzXXdRV6bV
	 4iFWkarUptFb6e/XXixUBjleOPQ9bLsBSWYJycqp5mzzqQ34alMG936fWKyv2Qw7iqN5K
	 6V4PMYx/IB5L+tsdirx/2kPRILyb0d6UKdb4525F/KbGmmF3CeTSKS0ckiXWhTfJ0iDQk
	 FZ8x6fW6z/oBOIIf7my7+P8pAx9S8wFEi4aTl4z9hrL2wT8YCo4++M8BmKfhE7bKy0w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797594875;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=UcLTsuhlw2avGEbxxfSI/CRE1hEXHwazZJ9EFnzYL70=;
	b=WiazmM3HBg1bgUITs88FcHY8vuJxU3NqZUqpimyIAASZJfMr4cp645lcrCxQC14DazTa
	 QNDyBXz9bQWquqRLr4aTRvyt7AlJOrubWL+Ns++S/jQ8XMakAS5ip9kfIKkW1aqOdnYYQ
	 ca5qaYubRMbpuMz3xyToCG903eu2xRKanwykgWwUtLX3CBcOln8sAWcgM3cJnDqI48dnW
	 WhN31ApP5LGxEQTiFx96ScVSsxssIm5HlDHHBZl765lWGkUnz6rohKGgP+So9FDh2zJfg
	 Jwuc9ooencia+c0++O6eudSZ7XVCLRkBdQz9YBD7dWWVhFMpsr5SqpLGJ9oIIIC42+A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4A93D1F000DA
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 11:54:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797594875;
	bh=UcLTsuhlw2avGEbxxfSI/CRE1hEXHwazZJ9EFnzYL70=;
	h=From:Date:Subject:References:In-Reply-To:To:Reply-To;
	b=e6nofXdCwVBjaSbmGybcTOPMvZjsFL41NSp6r+9JN6yGPJD2th77Dk1TF4Y3xMF4N
	 aT5H+na2xvr5JU7qTWaJmbG/dzPbzi/7M2q+dkA+7AEhLP67Q8Qbc3CPV6WBPK4nf4
	 3bOIb/Gved9iQQB2Y/FeFAGQ3xl4hZ8DK/odkOdVQc/USd2CRlbSy75X0K2CDJPfEH
	 /74l6OQ6i1YjzkathMXiBvd+mWvLLxcLO54koTURrBbPPzmkWHxWBY2y7jkVHUBxhk
	 YY4K+6plN5Dj88NuemD6m3HECe1TLwvwqg9FmaprsyJhK+mr1V+Z55VENSvnqYplXK
	 X9o943qLwy7FQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CB2F35529B
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 11:54:34 +0000 (UTC)
From: Samuel Herdman via B4 Relay <devnull+lk.gzpc0.passmail.com@kernel.org>
Date: Fri, 18 Dec 2026 22:54:14 +1100
Subject: [PATCH BlueZ 1/3] shared/gatt-client: Add skip features function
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
Message-Id: <20261218-client-features-v1-v1-1-0d4348f4151c@passmail.com>
References: <20261218-client-features-v1-v1-0-0d4348f4151c@passmail.com>
In-Reply-To: <20261218-client-features-v1-v1-0-0d4348f4151c@passmail.com>
To: linux-bluetooth@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797594873; l=2190;
 i=lk.gzpc0@passmail.com; s=linux-kernel-email; h=from:subject:message-id;
 bh=OAc/xNQivH+iUaAcj6SYVlyktdZo0hsV1nP8KGgBOK0=;
 b=gaN76cPnry+QLGBuMWMjY7knqsuZGdmD9xmQrynA1+aXftHLD7AfDa38O7l4sstp/ZPIM7lq5
 MB14HQf6NnJBmLMpj9lVbjoDTo1SSiksj08K9zt5hTFVrXvijvqgJl0
X-Developer-Key: i=lk.gzpc0@passmail.com; a=ed25519;
 pk=tqivbAq+N5SMZTlmU8VfcD5yzezM4r5J8zXeFSl+KIE=
X-Endpoint-Received: by B4 Relay for
 lk.gzpc0@passmail.com/linux-kernel-email with auth_id=1519
X-Original-From: Samuel Herdman <lk.gzpc0@passmail.com>
Reply-To: lk.gzpc0@passmail.com
Content-Transfer-Encoding: 7bit

From: Samuel Herdman <lk.gzpc0@passmail.com>

This adds bt_gatt_client_skip_features which prevents Client Supported
Features from being written, for servers that can't handle it. The
features are cleared as the server won't have been told about them.

Assisted-by: Claude:claude-opus-5-5
---
 src/shared/gatt-client.c | 16 ++++++++++++++++
 src/shared/gatt-client.h |  1 +
 2 files changed, 17 insertions(+)

diff --git a/src/shared/gatt-client.c b/src/shared/gatt-client.c
index 2870d5445..f4cad8fb3 100644
--- a/src/shared/gatt-client.c
+++ b/src/shared/gatt-client.c
@@ -49,6 +49,7 @@ struct bt_gatt_client {
 	struct bt_att *att;
 	int ref_count;
 	uint8_t features;
+	bool skip_features;
 
 	struct bt_gatt_client *parent;
 	struct queue *clones;
@@ -2105,6 +2106,9 @@ static void write_client_features(struct bt_gatt_client *client)
 	uint16_t handle;
 	const uint8_t *feat = NULL;
 
+	if (client->skip_features)
+		return;
+
 	bt_uuid16_create(&uuid, GATT_CHARAC_CLI_FEAT);
 
 	gatt_db_find_by_type(client->db, 0x0001, 0xffff, &uuid,
@@ -2753,6 +2757,18 @@ bool bt_gatt_client_set_debug(struct bt_gatt_client *client,
 	return true;
 }
 
+bool bt_gatt_client_skip_features(struct bt_gatt_client *client)
+{
+	if (!client)
+		return false;
+
+	/* The server won't be told about any feature so don't use them */
+	client->skip_features = true;
+	client->features = 0;
+
+	return true;
+}
+
 uint16_t bt_gatt_client_get_mtu(struct bt_gatt_client *client)
 {
 	if (!client || !client->att)
diff --git a/src/shared/gatt-client.h b/src/shared/gatt-client.h
index 65266e11a..5f210cace 100644
--- a/src/shared/gatt-client.h
+++ b/src/shared/gatt-client.h
@@ -66,6 +66,7 @@ uint16_t bt_gatt_client_get_mtu(struct bt_gatt_client *client);
 struct bt_att *bt_gatt_client_get_att(struct bt_gatt_client *client);
 struct gatt_db *bt_gatt_client_get_db(struct bt_gatt_client *client);
 uint8_t bt_gatt_client_get_features(struct bt_gatt_client *client);
+bool bt_gatt_client_skip_features(struct bt_gatt_client *client);
 
 bool bt_gatt_client_cancel(struct bt_gatt_client *client, unsigned int id);
 bool bt_gatt_client_cancel_all(struct bt_gatt_client *client);

-- 
2.54.0


