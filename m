Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796071589;
	b=vfvOsD9wFqH2OQ/mIqOB+EQHC2bXYiL8ZQ6KUZ9AtRZtmJK8TAzGPiU57Dhjlu/vWOhh
	 8GqMagI6ygnSWYC6I6IXRxMzO9GSEE2oxH9rV2FXxL9Dz9vo/VNRH9iDq1r5NhOzrPS9D
	 EMC/dcKCFrKbCp+VHt72Gh9i2pmTJDHNQhUkQojK52QFrIX+xuOIhqbp2ARB10Z4sdAOQ
	 3DOL6j8tfeBS5y7GKwfJf6SadSxSvJ4phC+vBTHVlgN5wtjNnafrFp9+yG4/vvSiFR8D7
	 f8koheGYv3Y2I4HVZL3OFKFYTa4T+fCxNektAsu89mHBtOHum65HAHwRNXejldommyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796071589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kFmF3uL5ymmVU6im72wuxXX9d7I9cbu7Xa3fAHO+M90=;
	b=IdrRVU2UXu4YheWjjuSIz4lrhAv77UCS2zYx6SbQtqA77eLJFsDeEsLpywCQ6ipgmofB
	 YRFf6KvjCMg6t3hEa1iwUZhM83l6VdvEM1rV8tiAP+jfJRR2h3L4ugfjBLuw8HIUyV2Cv
	 9YGRO4kedMzZHnW4SI/fKJAbvORkAcpB3Sp5huaji5n5EmDCwb7rGRyV1EyyBlm1YuaWW
	 0bU/5T/aUDkpWfVI2jbrqjgKmp2DhpQNbXeKxUiaWbuPA2bauRY2YWBSZWsg95pKJCEX+
	 lM3wswS64Tg8q79gty08ANYh5Y3N5LOlsUr7sWWuCW6VDUNqkVxO78qrjWXWgvhO/Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=KXRUdrNf;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95EB5606A32C
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 20:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95EB5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=KXRUdrNf
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso135523315e9.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 12:46:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1796071587; x=1796676387; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kFmF3uL5ymmVU6im72wuxXX9d7I9cbu7Xa3fAHO+M90=;
        b=KXRUdrNf+ScFmY+ZZyyP6zkZLSsmUs/pEJ+K0NuQxgGFgcWUL1bP4aCOczlhAJEHzP
         sxja7vo4xkMKPW938KA9WlY7pakvdseDWlpPg4S5a1pLu6YYZkXc2DEicEqEbjw2aEjN
         wQ+5tAaB1zQXP1YekSbdG4ySlY1/+zkjoAK0rnCdZQnPsQC1ZyZM7xmBwMwGXW8X1wuG
         zZocJtTSmc1vMmv4KVx/+eN+IxXFbZh/Ri+XnuZNIdA0ATrODsLjhEtImn4u5OzwSyqZ
         CFCi/VVeGTrTHOB0QgUsivFjqT7GiZ916+2Vq8GJEcF48bYD0xr5o9LjmvYTqRfvDFYD
         PJKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796071587; x=1796676387;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kFmF3uL5ymmVU6im72wuxXX9d7I9cbu7Xa3fAHO+M90=;
        b=c5TqLZFf9NnJEEetF6oRHCS49IAz3Jx2NedmGDGkRNd1Dy+ez+zbLoLGShNBPkCjaq
         AkVv5FR+EWCx7KBv4Eim9J5cF22dNYe8/vILw61py7S+OQs6Pj31827JjVR48u0JwHHQ
         FCA/Gsb2Ahw0s3/aFxPT2JnrcJRlaTQBnaVKI6nWoXUyTzOy/vESyF75PpIG8MDQPrst
         G5V1d8dEf0W4vndW9AWnAszFkJ+kowfZVZDzD98LG0Oi6uMZmgMOlCf5PdlrPk9CZYFj
         C2mmMeiHkW5Vcg4oKpk91tupixLBozK3DUB+rBllVvJC88mz02CHbNZ7Kzv8H5VQkc1c
         dj1Q==
X-Gm-Message-State: APuU4Z8lPqqmfXnGJiywp3yvYZPRA6mruWIxKuMtHnvE+wU5iOmAh4yU
	uF3YRi5brjsrQBy5j+VvQDzcmNnoaRGjeVCv2Ex4eVu4dSaBWA3jlorOJmuakbBhCF0=
X-Gm-Gg: AZFdTZd/uoaDrRCNd4ORJJd1UO2vSe6WH5JMMuVjt6vZxaswaB3giNTNzIizv+ZjPCH
	fFAOq6on6vWk4JzgS/6Gtl33VczYSrtW8X+NIf+BQyCVb50IGvd9NNrkmB4H3hMHnnrJU2dFYlw
	yXBvMj4QfVGbuy+wtAhjUfmyxhjCSx9bWLhGcykuEB9AW/4GOsOa7kv91ti5Vskj6qV99JWUY57
	qS8mlkPajwuXyhOF9zDnUXW1M7WdNZwCybchKusX8Ky6cc8jO0DmRbcX52naQh2y7Mrjg/uQpz2
	/DQrbq+kl2L4ZpIyn0XBtGQnWRmvHQ4LaLTrOMYpm0RdwPEkjoDu8KEy4HSiQJEH3E7u0XzY7jP
	0rSVfdL/Aj/p1eofGM016IHN9qj6rTRFcJaOfGNLHye3XQwvhqGY/g9DYWdOSkeYlpdDptUj5kq
	xONUeHmp6mt25GN3D08gvAY/DeZVNuJCb0iEavVs6bzpvYORAem9HwRSoUKb/WZ6jWWF1+XmsHZ
	G7iXaf9dwKLS5kqEtRvu8j4QGZyzarSlIjNmmyh0kO/42uq1iqu73Re4ITYJVgtu8bqr1cr+L4r
	o5Hm4TNGiJ5W9m/1mnaSZ0q7VyQndtk8Qab4SMZLqtUDkWKYCuUCrvMvrDuAdR8p0cDqNyKYPBe
	0Hmk=
X-Received: by 2002:a05:600c:8b83:b0:4a3:59c9:a747 with SMTP id 5b1f17b1804b1-4bb8880642cmr661706465e9.17.1796071586779;
        Mon, 30 Nov 2026 12:46:26 -0800 (PST)
Received: from sp8 (213-146-237-228.ptr.skytron.de. [213.146.237.228])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a680483sm67435844f8f.28.2026.11.30.12.46.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 12:46:26 -0800 (PST)
From: Sebastian <seb.witt@googlemail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Sebastian <seb.witt@googlemail.com>,
	"Claude Opus 5.5" <noreply@anthropic.com>
Subject: [PATCH v2 1/4] shared/gatt-client: Add bt_gatt_client_read_long_value_max_len
Date: Mon, 30 Nov 2026 21:45:53 +0100
Message-ID: <20261130204556.357834-2-seb.witt@googlemail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130204556.357834-1-seb.witt@googlemail.com>
References: <CABBYNZ+GNO-eVNC5B_4SqCdHOE+OHmXUaW0NwStd_BsbUzx35A@mail.gmail.com>
 <20261130204556.357834-1-seb.witt@googlemail.com>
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

Long reads are truncated to BT_ATT_MAX_VALUE_LEN (512 octets), the
maximum length of an attribute value. Some non-compliant peripherals
expose longer values that other stacks read in full, so add a variant of
bt_gatt_client_read_long_value that lets the caller pick the maximum
length to accept.

bt_gatt_client_read_long_value keeps truncating to BT_ATT_MAX_VALUE_LEN.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 src/shared/gatt-client.c | 40 ++++++++++++++++++++++++++++++++++++----
 src/shared/gatt-client.h |  7 +++++++
 2 files changed, 43 insertions(+), 4 deletions(-)

diff --git a/src/shared/gatt-client.c b/src/shared/gatt-client.c
index 31982bd29..f9806b0e3 100644
--- a/src/shared/gatt-client.c
+++ b/src/shared/gatt-client.c
@@ -3064,6 +3064,7 @@ struct read_long_op {
 	int ref_count;
 	uint16_t value_handle;
 	uint16_t offset;
+	uint16_t max_len;
 	struct iovec iov;
 	bt_gatt_client_read_callback_t callback;
 	void *user_data;
@@ -3085,8 +3086,8 @@ static bool append_chunk(struct read_long_op *op, const uint8_t *data,
 								uint16_t len)
 {
 	/* Truncate if the data would exceed maximum length */
-	if (op->offset + len > BT_ATT_MAX_VALUE_LEN)
-		len = BT_ATT_MAX_VALUE_LEN - op->offset;
+	if (op->offset + len > op->max_len)
+		len = op->max_len - op->offset;
 
 	if (!util_iov_append(&op->iov, data, len))
 		return false;
@@ -3125,7 +3126,7 @@ static void read_long_cb(uint8_t opcode, const void *pdu,
 		goto done;
 	}
 
-	if (op->offset >= BT_ATT_MAX_VALUE_LEN)
+	if (op->offset >= op->max_len)
 		goto success;
 
 	if (length >= bt_att_get_mtu(op->client->att) - 1) {
@@ -3160,8 +3161,9 @@ done:
 						op->iov.iov_len, op->user_data);
 }
 
-unsigned int bt_gatt_client_read_long_value(struct bt_gatt_client *client,
+static unsigned int read_long_value(struct bt_gatt_client *client,
 					uint16_t value_handle, uint16_t offset,
+					uint16_t max_len,
 					bt_gatt_client_read_callback_t callback,
 					void *user_data,
 					bt_gatt_client_destroy_func_t destroy)
@@ -3186,6 +3188,7 @@ unsigned int bt_gatt_client_read_long_value(struct bt_gatt_client *client,
 	op->client = client;
 	op->value_handle = value_handle;
 	op->offset = offset;
+	op->max_len = max_len;
 	op->callback = callback;
 	op->user_data = user_data;
 	op->destroy = destroy;
@@ -3227,6 +3230,35 @@ unsigned int bt_gatt_client_read_long_value(struct bt_gatt_client *client,
 	return req->id;
 }
 
+unsigned int bt_gatt_client_read_long_value(struct bt_gatt_client *client,
+					uint16_t value_handle, uint16_t offset,
+					bt_gatt_client_read_callback_t callback,
+					void *user_data,
+					bt_gatt_client_destroy_func_t destroy)
+{
+	return read_long_value(client, value_handle, offset,
+					BT_ATT_MAX_VALUE_LEN, callback,
+					user_data, destroy);
+}
+
+/*
+ * Same as bt_gatt_client_read_long_value but allows the caller to accept
+ * values longer than the 512 octets permitted by the specification
+ * (Core v5.4, Vol 3, Part F, Section 3.2.9), as sent by some non-compliant
+ * peripherals. Reading stops once max_len octets have been received.
+ */
+unsigned int bt_gatt_client_read_long_value_max_len(
+					struct bt_gatt_client *client,
+					uint16_t value_handle, uint16_t offset,
+					uint16_t max_len,
+					bt_gatt_client_read_callback_t callback,
+					void *user_data,
+					bt_gatt_client_destroy_func_t destroy)
+{
+	return read_long_value(client, value_handle, offset, max_len,
+					callback, user_data, destroy);
+}
+
 unsigned int bt_gatt_client_write_without_response(
 					struct bt_gatt_client *client,
 					uint16_t value_handle,
diff --git a/src/shared/gatt-client.h b/src/shared/gatt-client.h
index 0c5d118c7..65266e11a 100644
--- a/src/shared/gatt-client.h
+++ b/src/shared/gatt-client.h
@@ -80,6 +80,13 @@ unsigned int bt_gatt_client_read_long_value(struct bt_gatt_client *client,
 					bt_gatt_client_read_callback_t callback,
 					void *user_data,
 					bt_gatt_client_destroy_func_t destroy);
+unsigned int bt_gatt_client_read_long_value_max_len(
+					struct bt_gatt_client *client,
+					uint16_t value_handle, uint16_t offset,
+					uint16_t max_len,
+					bt_gatt_client_read_callback_t callback,
+					void *user_data,
+					bt_gatt_client_destroy_func_t destroy);
 unsigned int bt_gatt_client_read_multiple(struct bt_gatt_client *client,
 					uint16_t *handles, uint8_t num_handles,
 					bt_gatt_client_read_callback_t callback,
-- 
2.56.1

