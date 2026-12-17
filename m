Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505564;
	b=pkRwTPEHOPuNdSPOLp++KmPL6myI5LXhluFnB8OU4qzpvzIrx+QIG5JayvFHWBMDS/aT
	 0e/QLoG+vKhebi8wAkIU4DRL+dE8T0dbWAeEaaiVvX92XQkWQLmrTtNUb9cVZL/qiTV31
	 71mtbeUQ+vrF1ZEuzxZXxqJddwFE3Sf6I7q4gCyqhgsc3uIP6WtxoiMCDlJKXrtavrY+i
	 nvW2DxPxmhsWj2krs7kt36MAYW/7l5bIjDp7TB1SwoKkGKPcsmSGMaSo3cUJQ6CJSQyau
	 ETsxYuSVyWJVGBjIvSxMAJCFulmkUuAga1CNDYzl3Lkg6ovnvVcF6hWqj2ioi6ZACiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xHgn0vjqrJxmqDQrlq9EWkYlS/oSvmhDOezveB7uRyU=;
	b=xLGAeHAJuqzMogADIHZBN/6gmIJEACQbjj0Fob9uzSCz+oiAjCa1itVN/X3gsuBUSTst
	 JZtnka7UBl1GkOv5yHz/IlzbJpVskycE2bKqZmEC1MuQUHVpLzv9ZYoq1h7kGU8FDLgHu
	 etprgWYzLLoiTRBOBufJQ+1QAivc+w7ghn2fymrpBv46a8JmI2qzBwMMwa7gyBrk2H+I6
	 z9jmHXlMjTUYGggHfeL9g3Rj0+lqvuiNHporFDFedkmNvjRLJG28zObE1bvSf+0tRKWCX
	 JseBQD7wtDBvY0VA/2rwtZ/ruu2S1EeIYU0vv3MyhJG/ADAGNSdIGI823nMUcK8U/gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=irW9pm60;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F7EF606A33A
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 11:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F7EF606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=irW9pm60
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso361204f8f.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 03:06:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1797505562; x=1798110362; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xHgn0vjqrJxmqDQrlq9EWkYlS/oSvmhDOezveB7uRyU=;
        b=irW9pm60SdcG2V08znml4CWeMTPninFqGARPo9GG8IujpjF2BG6aNobkCI3q17t378
         bylfSZ0LhX0d4iFsrJWajY01wj0zmN6MeDIGVhCO4RevLbBYZoAnL98876Qew7Q5gqVB
         ut0vtp4Y1bZAGmWP5eQTXkCypHNPKU2wx/stM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797505562; x=1798110362;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xHgn0vjqrJxmqDQrlq9EWkYlS/oSvmhDOezveB7uRyU=;
        b=fghx745+Aup6f7d1woQmRrlfPbVVA/uCHxp0QO/8RVW0pJKXHn0JnSwTLOriHTYvGG
         WaKO/TdC4GDVjkGht0r2Cy1TbrZ4pPjyj275Bjj3wkGXGPzSa5Yr2AbiPoi/mWXCbR8v
         3uECwrLp6GoKLxxBMtrstM1663u1UWMYlkf0/JdFw32tcedWJ0M2Vxsss5Y8h698MqwT
         NHcJjKQM8wKqx+0r9gMdcRFelo6mJZS+OtRY/VcQSjxd/BHl4Lv9mg5A0aFXgTjDhvRG
         Lko0Z2aItpEbu1ygmsq9DFUynktidMwYEFai+EPDTzd3SiC8/oBhmALFRmMFMeYf3T7t
         E1Fg==
X-Gm-Message-State: AB4q+uEvFdBeACU6M41L98fkSnEx7QiYVCXTDE8WIQ4VUpquc8rrcz90
	/Jd9FbfwV/jSLPvYwKhzAp/DNdSGbhEhMQaWEFuRpf3dz616O1w0yxPyHwllqQMoPBiF9eL0uCm
	7Mow/itY=
X-Gm-Gg: AZFdTZcDsqsI0uq/fLghCK3DcQft34Rsn8WhPjChBe66PnjkRGoU/qPsUHUz+Xi3tCF
	ClgH1Mw1i0zdTNXB7xcatT/kJcVqxPL2A+5VPsRQBEnNcDvgIQMaAyIKnak15XXK9X1luUvZhVl
	mY04RVr4UgDlH+bJV8Mnc2pRe5Gr7g0VKh77rnF1yhfSq4Zm/+6TI0xg9YrIMQaXvRLY+8dzyGb
	YjDMfzGBPcMTC0pATLkg2ywMTFL6KvGRT6esCGg/1wyWvgU+3Jx4g2yuPPVqkmcVj9jLNf+6R0f
	qHF5jD3E/D8pA6V6b6WMS4KI9R+/pXyxAqb/L6rancOWHFFbN1LveRnz5rDcinY1pozVEvcVrgB
	6qp+bGBXfyLxpnbz3wSZG6p5AtDk4PN74izV7rQWYvsYUATnDhPkodk2gxJx2zobetYPQkOcqcV
	iEj25zcF++WXml3TdtH2p83Xjcq0UuS8vgF5J7HvH15B1XruyTnrSQ8v2XYRMN1+W3rMoNy6Do0
	YO6+HSkem2FhwHm3cidkb2GKeixajJrxtkQpjfaKbX4SPYCrcVCkDmP4LoVckpvYGHb89+lTJus
	7NyL0oaCCENkwncOKdSthIqxqZC22WlTg86ry0zhOuElg2pBnTurQMtCYrmIiwfHcLaBdVOsbad
	zN8W98Jbdo4o=
X-Received: by 2002:a5d:5d82:0:b0:4eb:4466:be3f with SMTP id ffacd0b85a97d-4ec1d988005mr2876472f8f.48.1797505561561;
        Thu, 17 Dec 2026 03:06:01 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:8158:78e4:5a52:9a2c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c819sm14453388f8f.29.2026.12.17.03.06.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:06:01 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ 3/4] gatt-database: Fix dangling pending operation after disconnect
Date: Thu, 17 Dec 2026 12:05:58 +0100
Message-ID: <20261217110559.1053724-3-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217110559.1053724-1-simon.mikuda@streamunlimited.com>
References: <20261217110559.1053724-1-simon.mikuda@streamunlimited.com>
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

When the device disconnects, a pending operation forgets its
owner_queue but stays in it. Once the application replies the operation
is freed, and the queue is left with a dangling pointer.
bluetoothd built with --enable-asan reports:

  ERROR: AddressSanitizer: heap-use-after-free
    #0 cancel_pending_read src/gatt-database.c:459
    #1 queue_remove_all src/shared/queue.c:341
    #2 queue_destroy src/shared/queue.c:60
    #3 chrc_free src/gatt-database.c:491
  freed by thread T0 here:
    #0 free
    #1 method_call_reply gdbus/client.c:1078

To reproduce, on the server, in bluetoothctl:

  gatt.register-service 0x1234
  yes
  gatt.register-characteristic 0x2a3d read,authorize
  0x01
  gatt.register-application
  advertise on

On the client, in bluetoothctl:

  connect <server>
  gatt.select-attribute 2a3d
  gatt.read
  disconnect

On the server, in bluetoothctl, within 5 seconds of the read, answer the
authorization prompt and unregister:

  yes
  gatt.unregister-application

Remove the operation from the queue on disconnect.

Fixes: 838c0dc7641e ("gatt: Fix not cleaning up when disconnected")
Assisted-by: Claude:claude-opus-5-5
---
 src/gatt-database.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/src/gatt-database.c b/src/gatt-database.c
index 94c511aa6..c7a924cd7 100644
--- a/src/gatt-database.c
+++ b/src/gatt-database.c
@@ -1002,6 +1002,7 @@ static void pending_disconnect_cb(int err, void *user_data)
 {
 	struct pending_op *op = user_data;
 
+	queue_remove(op->owner_queue, op);
 	op->owner_queue = NULL;
 }
 
-- 
2.43.0

