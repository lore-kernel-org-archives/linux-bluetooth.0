Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652629;
	b=bjWUITHTmG4jT7fw2LbA9aPLF8/GYSa8wlXQ3MQliE9Su3ZgfuUJjVzQaL64cbSUva0g
	 ZUSzSzJBDIs4XnzQIWJwoLPnGbwxZ7NIs1rb4HyQnMQE3ny7aobTsfxwdL1hR7vJftNjO
	 cZB2PFnUSznNxVuR7oNKo8Zno36KbwYYBhVaMcO+oaecVPfJrfYLr/OWFs3fipcyFrb8V
	 CCUFMHZA/a/IUkf6F3ktwPMYKuOYYZ+nk2ieL6ZWm78UmexTXjUl7iaaX6wrzoNUAENvs
	 pJnWfuQCZtrGt5dnQBW276oY9RVCfBWVvW3Xx2UemNDSWhCxu+5W00/tVYcuRDnn5+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y247u8Ii5KSz0nR7Miba2M3EPHSLIgiIHbWp8yfylYA=;
	b=5RGd2sIHS6/1Vsh8QUQDThErFnO+Gm34plIozbgnTBZFJTWToNvlwVQJ3f0IDiyWTOGQ
	 Jf527sVqNSKB9OsfEGo/rNcmupTS+Q5xCLAkg2UFXxjjdP3uw0TyFyTwYqMHOlJZH2uKI
	 kCQ/VTTH5ThyPs3ZIuvFrceA3gMEwDS6MxocgXfo0s4XyP0rYBuHLDSTPRsLzpaBsFwHc
	 0jsmp186QUCUWaVQ96fhqLBc+CHGcNsqpxEWTn+MPhyCrY9kUdlCGqVac2xwauy46Y4rU
	 mCXS/IcGZgRObH3FtaJnTJ4CygMx2J7eEpP7ZDG3exxkLhaHCiuTiqQMiGnlN01a4Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H5yGCtLB;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB522606A324
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 14:10:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB522606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H5yGCtLB
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48df4f7ccf4so321896f8f.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 06:10:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796652627; x=1797257427; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y247u8Ii5KSz0nR7Miba2M3EPHSLIgiIHbWp8yfylYA=;
        b=H5yGCtLBQGLkY8+Jgrv6xA5vlODblPCEGNvr+DJSVmjaD9XS47okiUyrqWnxzWz/T9
         ZZbizzJajBFpa+tmPRVOoK8a6LYWpqiRVlrwgEspZsBixlAtA9rMxrr/eBM0YEHhqSR4
         xwGQL9d6L9i5oIcHXzU8XiUIXKWrdndO7mGHTfLS/uTR2mh5qc6weCxQq7LLhSKl842d
         6P2n+LZTYZX+p0oRlz+mzPsKq/2VrqyHzqQYCbHMUwBQRzXtibuEmjDLmUNrVC9u7F06
         ZlTK0P9cHZrzWFH7FeoXsPAZwPxNt+Gy9R3sV3NJU3Wo0SyiwUVqviNJHCtcW9CugZrO
         s6gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652627; x=1797257427;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y247u8Ii5KSz0nR7Miba2M3EPHSLIgiIHbWp8yfylYA=;
        b=JH1FCRhc4QhDTJtp/L7Olp/1JQVlSujN6DIj6e6zZpPK1VHWdS3f8J+e1DDBDXVHC9
         IqwdEePoi3jpV2Tq++k8V1tIKvIVxssPbNPtL4tIzw488dosX7Jf0pIP+B1OvC/zb0sE
         /j//LIBcQEVRKmaDCYlZ9eTchG3qI9Zll2VfUYHIafM/F05d3MSY7XZnt0UgAxD3UEHH
         L9SMT8g2V8zVglifsUgR7tSGilvH+5qzo3Z9rIdDJjY90lH2ObGCqviG9qID9g/fdGWf
         QcvZ+o3iNX6Hebu9Exek4XrCiAnlOxfESN5knm9dyquAOs3gWw9IShVfYD7ZV71rFpg1
         kuLg==
X-Gm-Message-State: AB4q+uHyBvBKGB2C0RhdaLNo/BDi1lxpHSrxGSQa2fMcDD2FEJtFfsjv
	pvYGwh3QxA5q7d+0x5LiX0EeQ1FJVgR1VsHEqgqJfut9rkdqMCHWEk7xUUtqAxYW
X-Gm-Gg: AZFdTZckIb6HR6fTAxZ/mEA05gxmHAyBexMZdr0pw7DqbxtmvGTctdRtwO/g8wmK30J
	ijEnAmP94cN0rtZSWr+jEnKZzL5ZgOkDN3sb8C38oNOOQkohhiNijmX3PDXtYGzQMwVpYz9apUr
	5Rtc//I+/Ks4+3/5sc3MbMh10+tTe4okqbeOdLzZGPfTMJ8mE+ePVKhNNg8c9/9iSp3Vqzhk7xS
	B94f4QFEimZMCSoFHr3ujnq0wNTsRPa3ttjzJkxkS0HSiTPsaBsR09PNVTc8gX4zg+WFzT0Ok6I
	eMNzWQo2OfkppIOLAkOYLnHybkB2wAXJL3sql8AFALEL5dTs0nDFtyaJKKFkTh6FILHCHVJNpv8
	DZ05nVlV+FqZwZ2l+YFJO4KhOSAbWXGGNHnz7ngaZtguORGB1bz3OV3D1qo4dMnxsQsJwWSJ++s
	G5V9DCFpJASk0wmZy2rNqlAyjZQP4xChXOP19C3tFDh/zXQFXGn9sfG4oEBxEGsj8qHZ7Qecu7b
	aY9clhZk/l7O3zZERudVB1VtI2Nu5DBi8uN+O9h8j4+A/eGXCS/7Qa7Jl7Rdv2MjijaaBJceG82
	GUGQQGAbxwrlCmVuPzaiVj8/mCfkf41eq452QrMsYMlsCC0iow==
X-Received: by 2002:a05:6000:490a:b0:48a:f5c5:d077 with SMTP id ffacd0b85a97d-4d4289e241cmr17584089f8f.2.1796652626888;
        Mon, 07 Dec 2026 06:10:26 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3a9:da00:24e5:3777:bcfb:6457])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435dbccsm25668072f8f.47.2026.12.07.06.10.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:10:26 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: luiz.dentz@gmail.com,
	Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v3 2/6] Bluetooth: hci_sync: Disable PA before removing an advertising set
Date: Mon,  7 Dec 2026 15:10:06 +0100
Message-ID: <20261207141011.388219-3-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207141011.388219-1-rolandschober1968@gmail.com>
References: <20261207141011.388219-1-rolandschober1968@gmail.com>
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
Advertising Sets. If disabling it fails the removal goes on and its own
result counts: an instance can have the mark for a set the controller
no longer has, after it was closed without being powered off, and LE
Clear Advertising Sets is what gets rid of such an instance.

hci_remove_ext_adv_instance_sync() is also called with instance 0 to
remove the set with handle 0x00, which instance 1 uses if the controller
has a single set: disable the periodic advertising of that instance
then. The instances are listed with adv_instance_list_copy(), which
is moved up for it, as a controller can have more sets than
HCI_MAX_ADV_INSTANCES.

Set LE off forgets the instances without a command to the controller,
and with them which sets have periodic advertising enabled. The next
power off then fails as above. Disable periodic advertising there
before the instances are forgotten.

Link: https://patchwork.kernel.org/project/bluetooth/patch/20261127085525.264299-8-rolandschober1968@gmail.com/ [1]
Fixes: eca0ae4aea66 ("Bluetooth: Add initial implementation of BIS connections")
Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/hci_sync.h |  1 +
 net/bluetooth/hci_sync.c         | 89 +++++++++++++++++++++++++-------
 net/bluetooth/mgmt.c             |  6 +++
 3 files changed, 77 insertions(+), 19 deletions(-)

diff --git a/include/net/bluetooth/hci_sync.h b/include/net/bluetooth/hci_sync.h
index eab827dfa829..844f60eaa729 100644
--- a/include/net/bluetooth/hci_sync.h
+++ b/include/net/bluetooth/hci_sync.h
@@ -117,6 +117,7 @@ int hci_start_per_adv_sync(struct hci_dev *hdev, u8 instance, u8 sid,
 			   u8 data_len, u8 *data, u32 flags, u16 min_interval,
 			   u16 max_interval, u16 sync_interval);
 
+void hci_disable_per_advertising_all_sync(struct hci_dev *hdev);
 int hci_disable_per_advertising_sync(struct hci_dev *hdev, u8 instance);
 
 int hci_remove_advertising_sync(struct hci_dev *hdev, struct sock *sk,
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index c76ae0c5a2c1..f1fcd695bebd 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -2248,6 +2248,30 @@ int hci_enable_advertising(struct hci_dev *hdev)
 	return hci_cmd_sync_queue(hdev, enable_advertising_sync, NULL, NULL);
 }
 
+/* Instance 0 stands for the advertising set with handle 0x00, which an
+ * instance uses as well if the controller has a single set: disable the
+ * periodic advertising of that instance.
+ */
+static void hci_disable_per_adv_handle_0_sync(struct hci_dev *hdev)
+{
+	struct adv_info *adv;
+	u8 instance = 0;
+
+	hci_dev_lock(hdev);
+
+	list_for_each_entry(adv, &hdev->adv_instances, list) {
+		if (!adv->handle && adv->periodic_enabled) {
+			instance = adv->instance;
+			break;
+		}
+	}
+
+	hci_dev_unlock(hdev);
+
+	if (instance)
+		hci_disable_per_advertising_sync(hdev, instance);
+}
+
 int hci_remove_ext_adv_instance_sync(struct hci_dev *hdev, u8 instance,
 				     struct sock *sk)
 {
@@ -2263,6 +2287,15 @@ int hci_remove_ext_adv_instance_sync(struct hci_dev *hdev, u8 instance,
 	if (err)
 		return err;
 
+	/* The controller refuses to remove an advertising set which has
+	 * periodic advertising enabled. If disabling it fails, the removal
+	 * tells: the controller may not have the set any more.
+	 */
+	if (instance)
+		hci_disable_per_advertising_sync(hdev, instance);
+	else
+		hci_disable_per_adv_handle_0_sync(hdev);
+
 	if (instance) {
 		hci_dev_lock(hdev);
 
@@ -2392,6 +2425,41 @@ int hci_schedule_adv_instance_sync(struct hci_dev *hdev, u8 instance,
 	return hci_start_adv_sync(hdev, instance);
 }
 
+/* Copy the instance identifiers in list order under hdev->lock.
+ * There are at most U8_MAX instances, with identifiers 1..U8_MAX.
+ * Callers can then wait for commands without retaining list pointers.
+ */
+static size_t adv_instance_list_copy(struct hci_dev *hdev, u8 *ids)
+{
+	struct adv_info *adv;
+	size_t n = 0;
+
+	hci_dev_lock(hdev);
+
+	list_for_each_entry(adv, &hdev->adv_instances, list)
+		ids[n++] = adv->instance;
+
+	hci_dev_unlock(hdev);
+
+	return n;
+}
+
+/* The controller refuses to clear the advertising sets while one of them has
+ * periodic advertising enabled. An error does not end this: the controller
+ * may not have the set any more, and clearing the sets tells what is left.
+ */
+void hci_disable_per_advertising_all_sync(struct hci_dev *hdev)
+{
+	u8 ids[U8_MAX];
+	size_t i, n;
+
+	n = adv_instance_list_copy(hdev, ids);
+
+	/* Does nothing for an instance without periodic advertising */
+	for (i = 0; i < n; i++)
+		hci_disable_per_advertising_sync(hdev, ids[i]);
+}
+
 static int hci_clear_adv_sets_sync(struct hci_dev *hdev, struct sock *sk)
 {
 	int err;
@@ -2404,6 +2472,8 @@ static int hci_clear_adv_sets_sync(struct hci_dev *hdev, struct sock *sk)
 	if (err)
 		return err;
 
+	hci_disable_per_advertising_all_sync(hdev);
+
 	return __hci_cmd_sync_status_sk(hdev, HCI_OP_LE_CLEAR_ADV_SETS,
 					0, NULL, 0, HCI_CMD_TIMEOUT, sk);
 }
@@ -2991,25 +3061,6 @@ static int hci_pause_advertising_sync(struct hci_dev *hdev)
 	return 0;
 }
 
-/* Copy the instance identifiers in list order under hdev->lock.
- * There are at most U8_MAX instances, with identifiers 1..U8_MAX.
- * Callers can then wait for commands without retaining list pointers.
- */
-static size_t adv_instance_list_copy(struct hci_dev *hdev, u8 *ids)
-{
-	struct adv_info *adv;
-	size_t n = 0;
-
-	hci_dev_lock(hdev);
-
-	list_for_each_entry(adv, &hdev->adv_instances, list)
-		ids[n++] = adv->instance;
-
-	hci_dev_unlock(hdev);
-
-	return n;
-}
-
 /* This function enables all user advertising instances */
 static int hci_resume_advertising_sync(struct hci_dev *hdev)
 {
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 24bab42e28ef..7f50f81629cf 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -2241,6 +2241,12 @@ static int set_le_sync(struct hci_dev *hdev, void *data)
 	mutex_unlock(&hdev->mgmt_pending_lock);
 
 	if (!val) {
+		/* The instances are forgotten here, and with them which
+		 * advertising sets have periodic advertising to disable.
+		 */
+		if (ext_adv_capable(hdev))
+			hci_disable_per_advertising_all_sync(hdev);
+
 		hci_clear_adv_instance_sync(hdev, NULL, 0x00, true);
 
 		if (hci_dev_test_flag(hdev, HCI_LE_ADV))
-- 
2.47.3

