Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948453;
	b=IebhDqTFI5T/bxXbwkhbfq6UBdEekqjqzB3jnjq0++ngp4hRDgsBXD8E1TIhffTdrQu0
	 Zkz+QZ7kb9FG02NEfiAL336a3mneoa7ayFitg4uRuJfXyOsWn1B8XLxoz2dYRIv32251L
	 IVHdaxdPseJmQU0eajsspfh2p98tR5TsmMBXA6Mi/57V3DSGQtrLbY3HyAgWLbakPhmgt
	 +Ejg7wao7IoOVbv6f3GQ5inVw+9uyZ6A+GD85cs4ZQeZys8hBpC3Az2PSd0n3K6cmCcd3
	 FhQDf1km5lDlCgkT7XYPyknfgNOn8EUjInhUlUTXrwvRE3smkMws3IbAVQrby5xRNAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=A0aaJ2qqRGevoDkngcNGPkEnaI+mmf9VC4HxhOPzCaM=;
	b=cOyUKHOijeIxbgCWli3mnMEJQtQ66k2kBIHnLRFjxWephcYIaSKlKMEKLI8GFxLrMmmv
	 z2VZ7n1TJJ61ULB/5D3N7rLOwkM/yK6pLp0NWxlW0EWkGzTzqvkwpPKGODuvTqQn2WqbX
	 ZIJjDik/xx+jq1Yfw7EZJukpTknmWoTNM4D6NKMQLmThbn1g1WbjdGKPSSGNFcNsapIOv
	 W2lh9l3cZR9v2uMUzdfqHWSVTP8Iq2SkiJ1vioDwYphCz7Dhu1VAWywZd7TRGKII0phAU
	 aW7CZvvpo9NzXXRF+IlyIXKuTfgTO23ZkhvsSxZwP2mYmth2l4Lw7TmQlSAULxuJqfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sz6dW4SG;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 913AF606A333
	for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 14:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 913AF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sz6dW4SG
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bbe5374f4fso326125e9.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 06:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797948451; x=1798553251; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A0aaJ2qqRGevoDkngcNGPkEnaI+mmf9VC4HxhOPzCaM=;
        b=sz6dW4SGm+xvEqL37g6d7Vv7nFNjidH4KIYq4u6X4ZzoPFzvNHa73diAk8eQzGpBBO
         BGED/sGzOCwTbRusbiYp+P4nFcQFfYHppdRqiI8/ppi2+NJjDyqOY7s1CLzh8bNsQRU1
         29eS99Fvz+YAu1SntPcGsiA/Ba9hc1F0CS9Y82um2o04z4f/+1FVPJef0Zi3SRfRKc0y
         iU226WxbeisnN1zRJAF0MBxAb2BfT0Z+uXS28zFToL+LMnxjOiuXpXE832CDmdyO6tkX
         LtW2Nsvx2Zj0kHsSWgBdrPqPiKMlRyfl4oaGjSSkLwmEYY0jSUEfWK2UbUT3bjfm3Rtn
         +y0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797948451; x=1798553251;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A0aaJ2qqRGevoDkngcNGPkEnaI+mmf9VC4HxhOPzCaM=;
        b=pGUSqkJ+9g7abpk5E5JHI8TYw7iLYDWUz7KVfB44cdv271rsK7Dczb0+ipYb4YptNa
         nwS0fceCT83+tPw6O/4mjiIoX2ggAUGTm3NXqixWuTGdfUi0e+FGErp3sBig/Ye31VCa
         bchT89nxA3w6yxu4f7QswKG8oLrkZ5Lrevmr34qE2ZGi3QItw78ds1vXQ7jw+2iKGKCk
         hRzUxRhT3Bh0e9rvgOkhyQBAib1E6JMu2hwImHtvzr5X0GPYdmo2DEJ2C+qh0R3NcVCl
         JVMrh3rH27YmBgdnXHatqNFH1qyDCf7PtIdHjGN1rCgD6EjKGYyMi/IVGwr/4WYVKxzw
         hmDw==
X-Gm-Message-State: AB4q+uE0B8nU7hGbXnWBsN+g2nIYBL4PVXgJ+Urp7sqCEcAmP8K1e2rO
	Nnxqw/wj2TqghV7F+lRnMNkUkYnj5mHeINsM3dZyIfKwOMD5Sga9GfE+MLxPyHof
X-Gm-Gg: AZFdTZd0AHQ9atSgC6j90FJ9yrLhQX66H70CTgfXfyTUFsWKWjwT3aUs18pG5GOyqLp
	lNSzHxMiiGxe8VN9As2vqfrSwDV/urQVyDurqv+Hmf90mwdRbg2FKSLbmHdeh98Ov7/OttSrrRM
	j1Sbh/EtRL4E9QURI35udAoLb2UI6ebybH3iaXFXbZe7e6LKV/6FrtSka9gUUk9XHCQKX1+MXLh
	YikIEygN9yKZXsvTJ9Qcvf2PdOeXhMzmGlpHE+VKgPr2fx0TgzputDBIFnIQbAz9BubdsBDfAqk
	jJXXtxdT6aCzNVcPvycxWlP+2p3OtdTSQ7hKdl6WyWhOcBJ9rKDszlZ/clk+xB6sfLQqUJnHwrg
	R/gJkAf7f6QgUhUCAJ2ltxnBjudIyzFVHDWlEgjTyMdyVD6qND3y0/tcG4MbaVYs6sIFDY+NXEr
	S7BhQJ255FeBA5Ic0v8rLA1YNvC2pF8AP4+1+Gg+LmwTYi2xHpVN+etgSTQuLecgH7NR8wABzSS
	iLj4B8vO7DIg+8bMRm6+hjzmlRoqXcbSZYCI21SAGhAHdxa1phuUDqSgIGg0YCJYEcsH7c4sWwP
	Bg+WuTPu6idqXy+k5uGJa8UQWbLoh/YbvgeueLd2ee/GvfsdQDuQkU6b9eMCnhClGfh3K2RYKlA
	=
X-Received: by 2002:a05:600c:4930:b0:4bb:6c01:de9c with SMTP id 5b1f17b1804b1-4bdcf89498fmr29039465e9.2.1797948450856;
        Tue, 22 Dec 2026 06:07:30 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3a5:7b00:6edb:a554:bdbe:1b26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm301629175e9.7.2026.12.22.06.07.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:07:30 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH 1/7] Bluetooth: hci_sync: Disable PA before removing an advertising set
Date: Tue, 22 Dec 2026 15:07:12 +0100
Message-ID: <20261222140718.653612-2-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222140718.653612-1-rolandschober1968@gmail.com>
References: <20261222140718.653612-1-rolandschober1968@gmail.com>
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

The controller answers LE Remove Advertising Set and LE Clear Advertising
Sets with Command Disallowed while periodic advertising is enabled on
a set (Core specification, Vol 4, Part E, 7.8.59 and 7.8.60). Both are
sent without disabling periodic advertising first.

A BIG is the one user of periodic advertising so far. Its own removal
disables periodic advertising, but powering the controller off does not:
hci_power_off_sync() clears the advertising sets before the connections
are terminated, so with a BIG running the command fails and the power
off with it:

  Bluetooth: hci0: Opcode 0x203d failed: -16

  # btmgmt power off
  Set Powered for hci0 failed with status 0x0a (Busy)

The BlueZ emulator accepts both commands in that state, which is why no
tester shows it. With the emulator following the specification [1] the
BAP broadcast cases of test-functional fail, as the controller is power
cycled between two cases.

Disable periodic advertising in the removal itself, for one set in
hci_remove_ext_adv_instance_sync() and for all of them before LE Clear
Advertising Sets.

[1] https://patchwork.kernel.org/project/bluetooth/patch/20261127085525.264299-8-rolandschober1968@gmail.com/

Fixes: eca0ae4aea66 ("Bluetooth: Add initial implementation of BIS connections")
Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 net/bluetooth/hci_sync.c | 37 +++++++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 1213df28abd8..6f19bcf5778c 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -2267,6 +2267,13 @@ int hci_remove_ext_adv_instance_sync(struct hci_dev *hdev, u8 instance,
 	if (err)
 		return err;
 
+	/* The controller refuses to remove an advertising set which has
+	 * periodic advertising enabled.
+	 */
+	err = hci_disable_per_advertising_sync(hdev, instance);
+	if (err)
+		return err;
+
 	if (instance) {
 		hci_dev_lock(hdev);
 
@@ -2396,6 +2403,32 @@ int hci_schedule_adv_instance_sync(struct hci_dev *hdev, u8 instance,
 	return hci_start_adv_sync(hdev, instance);
 }
 
+/* The controller refuses to clear the advertising sets while one of them has
+ * periodic advertising enabled.
+ */
+static int hci_disable_per_advertising_all_sync(struct hci_dev *hdev)
+{
+	u8 instances[HCI_MAX_ADV_INSTANCES];
+	struct adv_info *adv;
+	u8 i, n = 0;
+	int err;
+
+	hci_dev_lock(hdev);
+	list_for_each_entry(adv, &hdev->adv_instances, list) {
+		if (adv->periodic_enabled && n < ARRAY_SIZE(instances))
+			instances[n++] = adv->instance;
+	}
+	hci_dev_unlock(hdev);
+
+	for (i = 0; i < n; i++) {
+		err = hci_disable_per_advertising_sync(hdev, instances[i]);
+		if (err)
+			return err;
+	}
+
+	return 0;
+}
+
 static int hci_clear_adv_sets_sync(struct hci_dev *hdev, struct sock *sk)
 {
 	int err;
@@ -2408,6 +2441,10 @@ static int hci_clear_adv_sets_sync(struct hci_dev *hdev, struct sock *sk)
 	if (err)
 		return err;
 
+	err = hci_disable_per_advertising_all_sync(hdev);
+	if (err)
+		return err;
+
 	return __hci_cmd_sync_status_sk(hdev, HCI_OP_LE_CLEAR_ADV_SETS,
 					0, NULL, 0, HCI_CMD_TIMEOUT, sk);
 }
-- 
2.47.3

