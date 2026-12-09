Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816490;
	b=AZ+PkBbIWWEpu1Cj4zC+hC9qiHVQXpN8hiVaY0vzDBwfgdTnBoGfm5ntZt4Wdv9JHBvM
	 ZChsI2efVHOZ6JjrxwMgQxiQC9vROQybxbrk27Hq4+AO604I7rGExio5Yx+e+GBy50JqW
	 8YsM2tu/rsW5kD+zgNhZ+RE9d1bYc7Imq68RnZ+fFh8T9x5cKoDz4queZJhqlKNNsnbiz
	 KxUZLeSo86i5Xo3baMqEA9Fn5ztgeITzn/FNT6wreovx3+ZEejN33HrYe4N++G5eDDgGG
	 s3Ujy0O4y3XLVMmzk2WlXMQTqhuikdXmph8LkFIN5oroJoddHRcEnKl2d5SMwr6QKPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
	b=NYAWr7Uzva5xjjVxLgRCjxdHPM1oz062KX1TeH5va+xpuMWqqhOthebFZnv+b9Rqf2vb
	 4o1/tatzhV+tdT0tNggEZ9zLNGC8V1YbizH93ETi0MPvo0GgEZRiBmsYG9kxiEr+ZgGz5
	 jFphxl7B5S4gtGJHSM/kyqGUpOvvB13wykho1m9O+TbnVJAJef8Uc59InHKl2JOK3DTqe
	 8mHqIZLDWUyGstFDyOe+1Re4OTtu8NMLlnq8iVH5qOfNZyqKESP8AQ8raob7A5EGuB6UJ
	 K5WAKELjQJ1Zg8PgSXlPN27YA+jKRCfzGpgrckRpleX+dTJEwuPEHd3HoT8xK6nEYew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wJrvWjPc;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E40606A334
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 11:41:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73E40606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wJrvWjPc
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb6756bb1cso893335e9.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 03:41:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796816489; x=1797421289; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
        b=wJrvWjPcEw75omijWBH6/ycZ3kovIafcLlJVzris5IoYd3FgcnSDz/K+cvq6zZrd53
         rAC79JzOFqFuXe2hADUvATDJcOTQwXzXIW1CuXUSLC+QAeVXbk0uLGik2CWZ8+Cb+w3C
         dgWhFhQfZ0Qa/A3OnaQpjD+TZicK+QrgAdzwvg0jBJas9tpstutZW9/1W8Z/Itqibyir
         RZK+e4wMSrX2o8XTFzF56R02khDsgiVQAIP0dZzwAXvbmp+/5JEesEqnHyc4Mffshi9R
         r+pC5+4QeydktvRJWj+XREMVB5fTDkrHPZdLcmoxr44Ere2L3Y6Py6C9eVLVRYCWyQt7
         PTwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816489; x=1797421289;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
        b=P6VFmbBOGA8uS4aQ+5i2Uf+HZXnLBxBJKeTkXUhpJ7uABGt/reCvRBy8LetJDSooTZ
         kfjlSKI6GnUYJWhmF+Bw6G2SGGfpwsaz/m86i9KPs2FJw+hWJvijMmEIAip/y8wR5x5Q
         zou0UFrMWouDRUu9ET1Xjm3//xZeIwZ59zpL9vstRlhW0UwXOsdHKRLUkMfx3dtXN48C
         tIT9Darrk3SC2CdEkid8dolqt2janthgspC350KlmzON9iQo8TWAe0DWn0sApbtOIcQQ
         MBRWShlo85NhDXiwECGpSzcNFo3K9UMHItLgY9gfH28guACI3SNPU2c9JaAXkHhd4ZUN
         76Ng==
X-Gm-Message-State: APuU4Z97D66h+f0D82TwC1MVAUEZfc6V0jwNA2L/thXe30A87trsFopp
	/KA58nsJ1UJOi/Lxaet8bSaA3x2fdoaQFn0u4ArUz6m1sduBAFQ/Vdfc2q2GbPCE
X-Gm-Gg: AZFdTZcSWHaPM7I76PWi11vJJpiruNaG3CjzVX0cip5DSwWtzvcEYcfpyRUmS0Fk5Fb
	VmbAVLH1As4Nx10LSWLr0CqskzMivNmRh1tWzoKQz6zhQFzi5TDRKKhlJfih5yOyJaurG0pTIqk
	txs6STE7QmesB89m2h0ZTJAdRDWsLnXX2cQCIHlZKAwp2cIKWjYbZHrGhVuHR26OYewfx7pAn6W
	859VRlGQzSi0bvVE7GsUmbV6KddLBlO4H/QCAm13bPDRCyFZjJxNAF5l32yiVQhDBegehKjI173
	TIFCaElpPLZDxEOaF+zppHVUWghaPPL6Mw9PACYysxMf9hAe5C/PUiHuFnUluchC07vFSXAh4Un
	bUieo9pqP1QAAAkobK5cq5XvH19qgbXwqR+XlDyYmBc3qlnrU974MoT6DX9GgktlzLrqhEn5SuW
	yg3fxENwWaTo0eztBu+vMX3ir5XzwUEOzGTLwxjGdU5CGDhhb8bQKVB9WLrJ5df4YuEHZOZqBoJ
	QsTWOZ2zbthwhbmEQwPcnRJLByO7BYj+P3/ssCImbVvqpPUcsh4rw3k+KodjJlQhTuhp1e6wvEF
	RBfW22ZDHGJXDVBKtvE/Ejoylg/Yzo2p+I+xiEQ6zoi+74SI5/EQJQ==
X-Received: by 2002:a05:600d:10:b0:4bb:bec2:33ee with SMTP id 5b1f17b1804b1-4bc11ede5a4mr13467825e9.1.1796816488820;
        Wed, 09 Dec 2026 03:41:28 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c21:9035:1c71:6374:8d37:f532])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0edc1e66sm25383605e9.1.2026.12.09.03.41.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:41:28 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v6 3/6] Bluetooth: MGMT: End an advertising command for its instance only
Date: Wed,  9 Dec 2026 12:41:16 +0100
Message-ID: <20261209114119.418767-4-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209114119.418767-1-rolandschober1968@gmail.com>
References: <20261209114119.418767-1-rolandschober1968@gmail.com>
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

