Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807107;
	b=ox6ihX7f2lBocWEWSiBXea/9QA+fMQdQf3PrLKmGQzsILZdEiQXQ5nn7AcHWTm+H1qfM
	 c3lc7NXXfQuPqECG2H0B+rb5xRgHlqgJF8gcK+/BBqwE1IIA4og4k4YajMjbuHZOkpKEI
	 CHGS90jBWNbmq1Z3o+9jpyNUxUPMM2NDvEWlZy0/W52lJAclFttf1zijWwQVf6J0VU7oa
	 vEqoLjJqQ5Dx9fLFQzCjJcfdNWyhCaQRZ7L+ARnGj2eVUrKOJRYbcdomEdk3GsWde3eLp
	 Jkfe50YmtmzJbcBef8n/ySrhB8eiSTXcwB9jJzbyO9HoAFxWY7ZEYPfmCRRjrktnRiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FPk4a7ADfNTKGhXDMS3QTZFyib24sZQxB3/hg3oVjN8=;
	b=UCEdUebtCLKc54X/yXukWozLnX35v/0pAav4ZQwDGd/troMO6YzUl4ic5InEdHAKwqPQ
	 37cBeXGnM298LBY+CEmv1F+tOQgkLPXod9E/1K3v2KKVPoqphqf9H/xRHd+Z5zAM/RXv3
	 yeCXyoIQUAlk+S4V4ntXhJeZwBW/dmZ5vclKWjofSZTS88ld9e2jaY2yTLeOZc4LgsnY+
	 xw9AEfNKClHzDku1o9ySVDWBYEZF1EmnFlIrTStY2ZRypgWWtJDweixpcA3Mb+MG1JqIT
	 pXf2DqLzGTW1haM2XjFywi04pbZiq3DqMnhiXW6NZ7l5t9uF5y50BTIFAtupK/EDPWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wIwhbpiH;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F28F606A33B
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 09:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F28F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wIwhbpiH
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-49355a50d11so32490f8f.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 01:05:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807106; x=1797411906; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FPk4a7ADfNTKGhXDMS3QTZFyib24sZQxB3/hg3oVjN8=;
        b=wIwhbpiHvbXDyYv9Wi0C60GFQnjsT4uGqmqlFA3AnTbcnAlabDFKw5OnaEyXR6ZTL1
         9ELPtqrUlrZ+2s3DLKh6XHYst8mKzrEyzyn1t1onzdOvNdgIgAmSkj4RilQnMLOGmpo8
         q/Kt45OvUPmHFTBGaYMHgfDRVcfhwc5yu8czijBQUfOYwc8QY78/AEb2yfF+SKFfg5sk
         6dDq8epuwN/yx1KkNy5TpAFYN+a9Mbc+amrPre4GB6swJMxGySKs5AS5dgzMAz03T0ma
         xB2WLrQJf9uQB6AHyJKr5HrNHDpuruWUDMz3bUEhigpxS5IWN2iWVI7OsZkr941KWTcP
         QOsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807106; x=1797411906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FPk4a7ADfNTKGhXDMS3QTZFyib24sZQxB3/hg3oVjN8=;
        b=y4cBP7Z2wClhM0AoRktn5bOjF2Mm/ifNTSr7Qr9FCwQ+AcT6fBc4YWQD4eHdKQdWGA
         JTsOZQV907kqWn1A6+PLRW8/gmmrpjBM5DtZXk0WABOtHBWXcIID9iQelxFGXTj3IAlB
         QkfLWH7opA1H9Hl5l5qbFoJx/V8+6aJhPeoLKv18Fnut1WkypP00FWEYXfdZ7Z07vi8J
         IOFy9xcHJepulgbhfLW9iSO8Fmqim8mKfDMdTOQRC6aTuu+xtenAoRwU5JGZrXPvkHgr
         PyCUWYdAF7t1brg1v2AvA+Lp/7ZYfZVYTDhdygh6Zw1T6OkcqtmLiz1uqLU7jTtnNIIH
         27WQ==
X-Gm-Message-State: AB4q+uGaShbCUZOe6Jm18vqM/JQVbV1hae9LySXbdTXn/T7RNAUwoUDp
	X5hTK3dbvB/xWX4n1gxpVbnGOnuC2TLQo9Nsd6n2trXtiCJujSNIOvZ0vlkDrzNflqw=
X-Gm-Gg: AZFdTZfacHg5VbeH0Dpw//FnJ2lpFNr7rj0wHPPp+Odg0h/DG8SJQaU9h+TwcyEgcqF
	MTazl9NIKToaYJGBmOP3NXD/eIQ1oRDo8ebG6//xNhZF/NwlTDbEJ7kztDRi5gNalI1DquKKvw6
	T5EcnHJEF8CC6AGnu4+bFtLb8KTboofDSZAwMZGyIH11jM90L82TDqGbQw108RUQWUZRe7Go31c
	jUfVGMYfU44gRi4o56UNbkbFVrcLmBLhuVK3Frbk+Fgmi3aHhq0eJNx1WU2ZlC3P0wnXSk0GQ40
	IY73jkqUg7x27Jo2ooBWyaPxwQt/sOE/nurccpeljYiWSo2L5c/hEdpcvRlkixmaZlcMmeXTyHA
	MmTArAVeOHASCxQwU7wBpYjSInXSKH0EDHClyCRhckoqpKQxHthh0G/MG+QZc4LAr8ao8ONON2M
	5SEpYny2esh02+G4QagksLJ5+NQQI2TjBDMoGIqoQ/2JaYCmGLYKAERXQcE8VIGuJMV0zNDbDIl
	U1phkwwxoutaNfR7+dpd0tne2DREMaVtAXh/sK6heenwt/rz+EtMeuVHqMap2D0rlWORcIEGYgd
	EelifGbTxGutvEQwZ6ruJyPd8Rf+0m1Wgl6k+CmeQayLmgGeDO31isr6qA==
X-Received: by 2002:a05:6000:386:b0:48c:698b:502c with SMTP id ffacd0b85a97d-4e0f446afedmr1031565f8f.1.1796807105431;
        Wed, 09 Dec 2026 01:05:05 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm4719519f8f.28.2026.12.09.01.05.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:05:05 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v6 08/14] emulator/btdev: Check the length of PA commands
Date: Wed,  9 Dec 2026 10:04:43 +0100
Message-ID: <20261209090449.175073-9-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209090449.175073-1-rolandschober1968@gmail.com>
References: <20261209090449.175073-1-rolandschober1968@gmail.com>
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

btdev hands a command of any length to its handler. The handlers of
LE Set Periodic Advertising Parameters, Data and Enable and of LE
Remove Advertising Set read their parameters without a look at the
length: a command which is too short makes them read beyond the
packet, and LE Set Periodic Advertising Data copies as many octets as
its length field says, whatever the command holds.

Answer a command of the wrong length with Invalid HCI Command
Parameters. The following patches add to these handlers.

Assisted-by: Claude:claude-fable-5-2
---
 emulator/btdev.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/emulator/btdev.c b/emulator/btdev.c
index 7c6307180..3987972ac 100644
--- a/emulator/btdev.c
+++ b/emulator/btdev.c
@@ -5977,6 +5977,9 @@ static int cmd_remove_adv_set(struct btdev *dev, const void *data,
 	struct le_ext_adv *ext_adv;
 	uint8_t status = BT_HCI_ERR_SUCCESS;
 
+	if (len != sizeof(*cmd))
+		return -EINVAL;
+
 	ext_adv = queue_find(dev->le_ext_adv, match_ext_adv_handle,
 						UINT_TO_PTR(cmd->handle));
 	if (!ext_adv) {
@@ -6034,6 +6037,9 @@ static int cmd_set_pa_params(struct btdev *dev, const void *data,
 	const struct bt_hci_cmd_le_set_pa_params *cmd = data;
 	uint8_t status;
 
+	if (len != sizeof(*cmd))
+		return -EINVAL;
+
 	if (dev->le_pa_enable) {
 		status = BT_HCI_ERR_COMMAND_DISALLOWED;
 	} else {
@@ -6053,7 +6059,12 @@ static int cmd_set_pa_data(struct btdev *dev, const void *data,
 {
 	const struct bt_hci_cmd_le_set_pa_data *cmd = data;
 	uint8_t status = BT_HCI_ERR_SUCCESS;
-	uint8_t data_len = cmd->data_len;
+	uint8_t data_len;
+
+	if (len < sizeof(*cmd) || cmd->data_len != len - sizeof(*cmd))
+		return -EINVAL;
+
+	data_len = cmd->data_len;
 
 	if (data_len > MAX_PA_DATA_LEN)
 		data_len = MAX_PA_DATA_LEN;
@@ -6267,6 +6278,9 @@ static int cmd_set_pa_enable(struct btdev *dev, const void *data, uint8_t len)
 	uint8_t status;
 	int i;
 
+	if (len != sizeof(*cmd))
+		return -EINVAL;
+
 	if (dev->le_pa_enable == cmd->enable) {
 		status = BT_HCI_ERR_COMMAND_DISALLOWED;
 	} else {
-- 
2.47.3

