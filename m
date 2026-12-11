Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975058;
	b=mVTKCSsv3pd9kuzQW1+Xj2eU7dzVY7CsElM2sRXgTV/sc+cpbMpgHrAtSCJnhfhKglTB
	 xnrzFUDPxttiLqA6CgILf2l+fNXXStL+hysGxWEV0JV9tCgTMeBIdmP5awko3EqH+aE9O
	 /vYlFTOsi0K9ioUdWf/YP1ngdN3tb+l3+lk1U58yX5/9+2DVCLHPaEf/gZ5sWyRFIDdG6
	 SBwFFbCirCOkSxsUKAi0LMqYJ6osdh8CnMnDSE3IgHPu6X7eAMniPiwnIn5X6ou6cIegi
	 eppDC9qXl2fjDytudtBplFFBkjfPaN5DX4YCCxwAGp8dLDGL+nLPoWp7KAZwkIlx+WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
	b=ngsUPhy2x42K8sHyeobIwoQogUq6QNWKQKDjKrRifLyXppo47h5ota2Xt7l8Xi85SLh3
	 9BH/4FDy6sqedmC7xe10gK6reP0ExT26IGS/U13/dUbj5MPVXSz31NNgYbxgJ/Eo9iIAI
	 lwkuXjgQ8zwtL+aSuX49Wh30I5nrA8nmm2Xfymg0MxRCvooi8XMHgbJIh4nDzAu+CljwA
	 sIlKqrRS/Wry6/sDZZT0VOsanlpvuFKYFvuLKcNCGdkQRzO6z5/RVmVPgDy6X1a1f0Yc9
	 gEsMgduw626o0q6+HSuJwG/ZtxonnwRUtoyCITmEXn03fmBm1XQKASB7cngP8xzpjUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CKaRG3Bk;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB0DE606A336
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 07:44:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB0DE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CKaRG3Bk
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-490b7266f7bso68736f8f.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 23:44:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796975056; x=1797579856; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
        b=CKaRG3BkiTIll8E6udLzEk8Hkn4KwrbZoguU+qVuhUjnuo+GKtOxvLJklqvJvyjuMk
         3cLIZ0CkMakQRa3y99ormDHqJwZnm7NwOVIYZHQEY8U/7RFm3q2RwycPgwjGjSvwNHUD
         qfj+HaHyU/DkrNy3PZbIGipJPrcxZqYmPIm5UOdfmr94Humun1TDVn5Da4BLZfS8VlMo
         5Ou+ZNyCsIzA6CT9g3HnStjcV6FiUDXvK/08DtEcjZyv9opx63SskIW5grFWImnBpDZn
         QXyR8uunKIKOzhJQqGQUg53liZ0snXHZ1kaCm+SKOSTxllGq3+c6XnCLFdazMf1gNBuf
         GeYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975056; x=1797579856;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
        b=z2y6daTVBQLMmMVcLDLSAwkdiQT3D9palr0LtgQg7C7Ur5yjLnsmmi23TOe8GnlkK+
         76TzuCzWSaYlDTpaua0Lusthr7nQH24mauJTbcO18au7rwnSCAsw4qwF03pl/TLLuDIl
         sq2vze8M2k1N+7cQCYDNLfT5G9l6H1jrYEiz8g2Z7E8YORewy2S51AyakgwiN/TEMd6e
         iTuZFHEEU03MkW5p0CwhT34J0W7DuVN53NcVAkxk+qe1QEUQXX4mMf7LgWhHorGo/LmM
         L9IeP4t4qdALsnPaDt1waesWOcMR/FdfkxLlyqVD7U1Xwhymym+Tj9DKoLeX1v9DonAR
         0n1Q==
X-Gm-Message-State: APuU4Z/ouY4nvTfNAnYet531qD69cs4b3eUTwKFOxYrkvBMoLERtzTTa
	Co/P7DfejVJirNjDWBzPf8rdAGFgeUqS26cWMwBr8PYgKJBzhf4yU3E3fKEbBci+pyA=
X-Gm-Gg: AZFdTZducWRLetxswwVhPNtP/dAhsHM4f+nVwrZyMjYxe6DCpNBKZjIrt6eClUH1gSK
	sYNPoZgxOj6G+w7cj03cMJOYEvaF3MnX9hJnFhCzfhh5gLEDwUErZKpCxqo1dCWCURsTEADu04n
	ncRwmtqLmv5dCq3DgP7ChPM5dhtmLEExCBvzGF+TRwwbJLYkHOy0eB7tN9HjnYljz98i4tZahHG
	oWoStnTAC2GKnGhsAakpQLKrBTWRBAfJigvIqliGTmWgwSHvfY+YPKSiVMcXHlyYwyvlSpFamOb
	Mi5ww8NtVD8jpFLJrWfOkwfjk0O6wcaK1pqk08hBVTua6EkkzlkZjffi0V+mbMA8dUIhaa+VITX
	BXD2YoINHsAAN2aD1UU3ZR1QMlQ6T6ngTQfkWmGNf7kbUrgzliW7JvcxUQi/EHWEvBWqhewMaQq
	1CK9a70f49JxdnKcSI6qFKtE53MkpSVs83KAGTRjr7PL+ODByNvmjaOai6uVMV4O+xy8v5XMlDP
	E1C7bsM1DdVHO1EFlhqw7ZYLgTlAeH88k9Q3BmqMJz0n66k8YsICWsZ/l47SRYf/8+qehrWRRYS
	hMfUQwnFhVC7ti1Df4uFCxTYi41Y/4ZZr21ZcMo1d/Mm9rmZY0If
X-Received: by 2002:a7b:c001:0:b0:4bb:b884:7ec6 with SMTP id 5b1f17b1804b1-4bc2e51d8camr4058745e9.0.1796975055946;
        Thu, 10 Dec 2026 23:44:15 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c1d:59d1:bd72:ae32:b939:b1e4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a3f92aasm31588165e9.2.2026.12.10.23.44.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:44:15 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v19 2/5] Bluetooth: MGMT: End an advertising command for its instance only
Date: Fri, 11 Dec 2026 08:43:58 +0100
Message-ID: <20261211074401.50950-3-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211074401.50950-1-rolandschober1968@gmail.com>
References: <20261211074401.50950-1-rolandschober1968@gmail.com>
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

