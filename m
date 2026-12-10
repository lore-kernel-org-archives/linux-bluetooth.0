Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937479;
	b=h2F1OzbtA7IVefQs72uFWqxL/Qui+kq87DPRZV1SwiQLJ1emUSLMWZVurs9qtgv6uQ0z
	 aeemiBR9beAFFGfjhjG8DXwLAlBmUfKTr9nwbBA9rPgivGy6QJ9JPoNjGkMT8laU+kkHB
	 +Oce2nREqhMX2SDljbJB0z8r/65vU4DRaR7mr2d4WU7IFkS8gK30/B/Q2w0zirBcMCBN3
	 oMXZPP3WwFHEMyCXowtIG2QyrXeXqeLSQeSsMtHF3PhgcNocOrnZWrdcOXeqb4t2KAEma
	 NfQwn0JokQboABPijlN38F0Mg/vL6sqFgvICY0gj9fxpGkWsgRPxcvIznsg+dxPvTWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
	b=PmvDPgbj4yjkAtkxhcIeYto6EkqDBmlnCsFEdU6VDWpozijsXToPkq48nQCLXHwGu38p
	 8WXRsWw9YMb5p6CdxqD99I/c4xnseNGfcGULKT7tHzo3MVFYXNRx99pw6gBNdCZaZCfRG
	 ziZN+y0Fgx73jmAX2n8ewr8ld3Ig6ujgQJMXW82pkdcvoOlvEWycnsnSoR1qa+BYirLUv
	 MAhmQHsslIYCXvRQwWXXz+grM5tUUQAWkvn/4UUoun9XhInqCSzPBK14mHYde+WbRgHG2
	 JH7S0MuT1+u5HasiS6/a/MVj3FXbuL88sVeQXbbWQC6xWrUE73DY3eQ5wxcdtLdYAKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WVNg02tU;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FA93606A330
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:17:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FA93606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WVNg02tU
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48df3912dd2so24582f8f.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:17:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937477; x=1797542277; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
        b=WVNg02tUvxXaRSag2b5Bgab9/9/GJDDRsXbF0zg3MoMJJ+kxwlhjs3z0jmkGppneG0
         mzWEL6qKEaXnEcKBtcci86SDi4T2kBXRsmhwhq96TVGN6WGWTYk4pKt9IPVXswFg3E08
         yv5nDIoKACPJAXUchAfegOusfWLoGua36pXTsj8L6URY9lz4xbAu/QWvrjNpxcndL/eu
         Cy1gg6TmOshYoa64OhgrGed+S2YqdhLj1vtP57cseA+dPlik7BncRXboI9y+98QMINBe
         L+7DXWOtSwMpxZPUOo4vgi+2+GFtCEirqXOrGZrrtUKa3dKf3EV4HFfTBNv9Iq/7bmu5
         ebPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937477; x=1797542277;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
        b=ZIjwlCPYy/MuajMq/sNpqUF4RdZGbUrLk7kJr/uQ3vdRrOwd7UhhDbrOoPXPZMxP2G
         GdxPRqXGkt6ccNLUFFhCClXttajHTkDcooyk8X6tmPPXU5M9iN04XQgjSu/dIbpeXaFT
         aVKTk3QXhveeBxaHbO52OiRyw3Vmft8zgLK5/fLtGo4Sp7xU1eFnLeq50zpzW6AfISAB
         xb4T9OltRIY0eDJsk3V70EIVvYgN3VGyb/9QJIrHx69jfRYJhIzUy+KnGgr8eUmqPrsM
         DOs3oPxOpFz8pxBfLmNlfKSKzF7lLXkFuqSWVJwpmrPlhNt2sbMMDfBvob32GGRjPGQU
         8qRw==
X-Gm-Message-State: APuU4Z9fvUkDis44NoU2js6AY9UG43RQ8Euzj1Rrek9iH+sUjs5XMHf7
	0mZcAoAX5fF8+LpcLR/q0/ipcMV3+9lUPUqpYoSyvfXk7wvLatDeDZZKzt/farPL
X-Gm-Gg: AZFdTZdUCQ8dXvWm3glWHMfp+vsVdYeFMBNFyJS5j/JCePQjoZjeixBETa0g0kJr79F
	O+j5azWM3i7ky5D5gvBJdX2dig0PPSE/UgvcfEj7xRCKwUOHsNb8Z7mFFrGH7kKJYRROZpkALyN
	+mDZaAbcV0kgAI31lGb6Rsd6+9lLI1gjLItdjYTlJMVWTvU2wkcIMd63c3CVXxj7i61dbvDKee6
	NyNOsV1xZqylu6Q6MBnvtF/OyC75s8Zk+vHCSjndNAYtBxgMVrWFUugYJlIM/XjT5J2tmulJubn
	ED/MVInJoMZQ+4AuMK+H9f0oEVcLQOCS4gtNeT64H5ecpCsOwGootZr1c8Wes7CeiU/VrxidKnE
	4VV8GNa2alZntTKx2azS8PG5KRX+BBWLQdn73dsPwO623xgYS2C//ud5U2j+AaeqifMScEn8kZp
	xZ08gCZsiYpgPHlc9FUIMY32zo/HUWfWx6GoM56c0iIRBs8wR6LOMXv0xeU9ZjkpXsAbX3Yrb8C
	bi0wIZU9OSF37p4zE/9SEGy5iYCozQ3L9pAepZVazJNUB/bK7wgoVk6oahKvh78RylRKpIaAQ8A
	6RcHEfgnIY2c70B6qViMdEIqKPUP++rAAp8yW7OPY9ASF1dp7Kc=
X-Received: by 2002:a05:600c:4049:b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bc28323749mr5058995e9.1.1796937477235;
        Thu, 10 Dec 2026 13:17:57 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3a6:8700:5cbd:d9e7:e8c3:398d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27f4a35fsm15826335e9.12.2026.12.10.13.17.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:17:56 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v18 2/5] Bluetooth: MGMT: End an advertising command for its instance only
Date: Thu, 10 Dec 2026 22:17:29 +0100
Message-ID: <20261210211733.1095214-3-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210211733.1095214-1-rolandschober1968@gmail.com>
References: <20261210211733.1095214-1-rolandschober1968@gmail.com>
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

add_adv_complete() ends Add Advertising and Add Extended Advertising
Data. It walks all advertising instances: on success it clears the
pending mark of each of them, and on failure it removes every pending
instance and sends Advertising Removed for it.

An instance is pending from Add Extended Advertising Parameters until
its Add Extended Advertising Data. A command for another instance
which completes in between takes the mark from it, or removes it
although none of its own commands failed, with an Advertising Removed
for an instance whose Advertising Added was never sent.

The commands run one by one in the cmd_sync queue and each has its own
completion, so handle the instance of the command only.

The periodic advertising commands which follow rely on the mark: a
periodic instance is not advertised before its data is set, and takes
its parameters only until then.

Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 net/bluetooth/mgmt.c | 33 ++++++++++++++++-----------------
 1 file changed, 16 insertions(+), 17 deletions(-)

diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 24bab42e28ef..107d0b1c3dd2 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -9230,32 +9230,31 @@ static bool adv_overridden_by_global(struct hci_dev *hdev,
 static void add_adv_complete(struct hci_dev *hdev, struct sock *sk, u8 instance,
 			     int err)
 {
-	struct adv_info *adv, *n;
+	struct adv_info *adv;
 
 	bt_dev_dbg(hdev, "err %d", err);
 
 	hci_dev_lock(hdev);
 
-	list_for_each_entry_safe(adv, n, &hdev->adv_instances, list) {
-		u8 instance;
-
-		if (!adv->pending)
-			continue;
-
-		if (!err) {
-			adv->pending = false;
-			continue;
-		}
+	/* Only the instance of the command: another one may be pending
+	 * between Add Extended Advertising Parameters and its data.
+	 */
+	adv = hci_find_adv_instance(hdev, instance);
+	if (!adv || !adv->pending)
+		goto unlock;
 
-		instance = adv->instance;
+	if (!err) {
+		adv->pending = false;
+		goto unlock;
+	}
 
-		if (hdev->cur_adv_instance == instance)
-			cancel_adv_timeout(hdev);
+	if (hdev->cur_adv_instance == instance)
+		cancel_adv_timeout(hdev);
 
-		hci_remove_adv_instance(hdev, instance);
-		mgmt_advertising_removed(sk, hdev, instance);
-	}
+	hci_remove_adv_instance(hdev, instance);
+	mgmt_advertising_removed(sk, hdev, instance);
 
+unlock:
 	hci_dev_unlock(hdev);
 }
 
-- 
2.47.3

