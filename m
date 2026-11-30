Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796065469;
	b=i1rdm4LLWE9ggHHFZ0lhVxOA1B2DpwDAeYjaVX2jPO1RFEMTZTmmYk8PKOuivFmkV7Y7
	 Dawi/Doy4oZDRx+ZzF9eohkJbw8FIdJMiVHw5A4mhU/VG9hS4DDXp4QtKChoRxGuemvd+
	 QmOfQ5mZbO5V0ZvenAPboe1WbKIV8ccPNlqjcuqS/quANJ/yHvwNqA0gAJuE+RAGts/6M
	 ouiGNay+UORAZfipiuhHSkd4bExnd2OmeHzw0fYnfwW7J8/6oaxZPgmKqiV5CNeIlr3ES
	 Rb7ZCcLPN4Pvlc82do/f++Y2sDudsOSbkJiQ1+JKaZCAFZDZmKUOBSpZOpoUvQPbOHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kFmF3uL5ymmVU6im72wuxXX9d7I9cbu7Xa3fAHO+M90=;
	b=S0zV4elRwarEm8rU47Wg8769r/E3SSfBll6IRQdpR2YavoIqNc2YlN6Yianz5XfZtjir
	 4UCI6dbt5kL/5F9erfyDVWqH51dzClS7J4843sMuQIF/LIDf5KYH2z5WJzoobKfvs6Upp
	 +6+H6PVs6Ku20m6ulr9X2v+4MKjx+VO0pJBk1qDQzpNmagP10bUPfTVLJNon44iRPPlar
	 K2ctIteSkWC6rv4eKevQWV+imvCdaawFI2QHqdtaHsclMIQX0e2WVtX0EafIKhzgDhnD9
	 LmWHywlGGvHh9nZtG3Oqmjr3+qRupJ/DqpuhIuYijiN6NmL34oaC9Sq6/+bgGth2O5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=xIRANJnR;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C48FE606A320
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 19:04:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C48FE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=xIRANJnR
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so75849125e9.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 11:04:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1796065467; x=1796670267; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kFmF3uL5ymmVU6im72wuxXX9d7I9cbu7Xa3fAHO+M90=;
        b=xIRANJnR1lRbD048LKVCharDhG2Bux8gYs/oC7ekWsc+z9MccIYJU/rE1AqMZws6yc
         O0r1ZOg6XlI2DVxEiNVaDTfKfYG4Rk8HwjA9eKjTm7qRQHjxHgjcxAiVYrMbttxWlFiB
         EaeD8Czv7RF0bBaGt2r+SZzXAZ4uPikSFOzbfxbiXvefKMPl79YkOe+qPitYkZ5SywIT
         atzOoJW4rdEmCbCZX5cYrfPDqahHX1tRba17WCzcSDi5S5he5/vPmed7Uym0auuyh6vH
         L1e2/yQ0fxrFqP/StpSbVP5CDagD+DvGTRPqlUV8BNreKdgGpG+A9SPB7/NBKVwUmcfm
         qvYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796065467; x=1796670267;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kFmF3uL5ymmVU6im72wuxXX9d7I9cbu7Xa3fAHO+M90=;
        b=gAfnLmrxZbW/St7ejmUkpUq2dtSqxWzuM8wZq2neuzd0zq1z1DLJ8uESTHc9TOTKOG
         ZffiVrzsjiF6ypmdWsZeYM5hM3nt19mKtVVfrgqedmBIQsgSh2P1tnXrqKvsSUQH3Yuu
         LJAreN39IleoxyWRX+wbwQ/Nd3aHe+1/tkUa09LCl+Gl1w4U+lw5pel8zDSN6dYznvKN
         iHPxV6SXHYwabOxnpY+8Kd71lElG2rUDjbPF/z5eBsNKHaf5yf9Iegm/abHfJHCR5d9I
         g0UKMLebiqkFPf6C1y0D4hfw1/34n/OyPLwi9NPdgvQp2BlB/QrymHPLZ+5n9jXVgL/Y
         8/cA==
X-Gm-Message-State: APuU4Z+shuk+/o9Xt+yEhuKcBcLpZqC8iOUjIjdR0OVaLmVlrMMUFsdX
	jd5JVaKGQFaejk19b7SX6p7MDDVRxE3FuFKsp4DAQIb/mCvS9cmnPjt/FyLgKAxOsH8=
X-Gm-Gg: AZFdTZdkfonA3q5UX++eY13Qlk9SNxGt63Zpf20CXDGwHYUGftevUcrK5NnbuOZS7rv
	VCGIcA4vE6vArVdmcs22EePheAHjJdnjqRyoRZMe4AE7p7+wBbmwDYvNrIe5AEt5jjDCT3DUPrG
	n9/ANa4ZehoY9PuyZNxGhlTk0MGMYlxYDkmkrZo6ud90wgc0R23Zae0qQyno11/W2ZIjZgyQhIP
	BxP8/tp0Lv1CRS0eHNr47Lz0dO5pnqOlcxObRHDdF7G5pLMh31CR2/fVFxz4IA2/fPi5MtwGldQ
	+GWVGlEhT4vcYYFTivzdUtRzFMnGZPzJ7MxuyMPiTHIssW1vq/QUnXDffonmy0ejbo0AgqzZtyX
	SflJfVud1uQOdbX7xhScEA7C3iOUrrBO1VeZNYFNFRZHrLJglYNsRN/kYYu5ABOGCNnH4gSqG6m
	6b63yUd3jokB2Y+nf9QhT7QuKWZx/PvFqLS1XAJGos8oRjR8vurtCrmXLmv+iLRXtUufUCulnnA
	qccmt2T5+oFjMB2GZFvcfwaMYtJFHw+LK4XeGq+mSbNZLPEON/jEn2gOwMB0XkGJPz1fgWilNAJ
	ScFJqetdGAU7O+JdCNHpG2tWNJeiS4f5qOcG8/d/VUWcA3Qbx+XH7PUEdg==
X-Received: by 2002:a05:600c:8906:b0:4bb:a60e:a316 with SMTP id 5b1f17b1804b1-4bba60ea355mr306881015e9.12.1796065466920;
        Mon, 30 Nov 2026 11:04:26 -0800 (PST)
Received: from sp8 (213-146-237-228.ptr.skytron.de. [213.146.237.228])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b09bsm1727776655e9.4.2026.11.30.11.04.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:04:26 -0800 (PST)
From: Sebastian <seb.witt@googlemail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Sebastian <seb.witt@googlemail.com>,
	"Claude Opus 5.5" <noreply@anthropic.com>
Subject: [PATCH 1/2] shared/gatt-client: Add bt_gatt_client_read_long_value_max_len
Date: Mon, 30 Nov 2026 20:03:39 +0100
Message-ID: <20261130190340.201189-2-seb.witt@googlemail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130190340.201189-1-seb.witt@googlemail.com>
References: <20261130190340.201189-1-seb.witt@googlemail.com>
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

