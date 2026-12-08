Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735600;
	b=k4tvHj33LabbWfyBVLv5YOuDxUHGyHAjkOB+dsZzX0D/zaZvGGvfemdTLgKOwMX5kDPQ
	 HBaIYOZp73xV8eojMCkpkBP4N31yky/DhNHDDw+7XTRQPh2xvtl5amMYpAaPu0JII/p5G
	 LSDkGHDQYA2CsQIqloGARer2Wm2hMLW7lnVWprKsI3rcC4Fq94Xe+lK/TSyI1qhjPCjGA
	 O0MdYvLtNbNfmEaiBmT6qxuWjdYr3jBKqBHP0iuZPA37ARvfFbbtSua98+d3RXO2KG5EQ
	 kM4Gyf/8kCgwM3iqGvt4kPgt2knO2COlP21fDj/gHNorpMKjtq1O8o+aWY9r3eZntAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qPfV3G3CmdfFVJdV/VMLVhYlU1yg1Y5DafsdcsnY1IU=;
	b=qy5dox6YV5XiukptSvX6pHh/Ty7XcExqyo2HIh5S/nzne888izIOPv4/HmhnuhydvUAQ
	 mM3+5dUv1xwi+h/6RrSXBAgLDIQcWlYEliCXX4FEtSkQeMMJfa8OF9+5ShBcDM/8/fL/q
	 xZp4/j0vveRSDYzgYcBaXhud1DLqKe3EgjJubEyOQVskaQA7ci1HdWiZd/7RPfbvqnwls
	 ttle0OeRPGfwuochUBjW/N4Y0GJ/wYM/XJ1M4yUyddTbN80ByPSrnPI54cpB//En/+Ci4
	 pzGOcYCXop/aA6ncVblkr9IX2RrWiW4kmu1wuzvMZLJq4D66O3Z6QYHZuBc3K8k3Qog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RTwl3S0K;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 997BA606A32F
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 13:13:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 997BA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RTwl3S0K
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb67b3a18aso2833505e9.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 05:13:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796735598; x=1797340398; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qPfV3G3CmdfFVJdV/VMLVhYlU1yg1Y5DafsdcsnY1IU=;
        b=RTwl3S0KbUgZsU3VB6Xd0wTN9ko7dvDlNH1Km6AIHSa/jkAjgic4kZiOf5QPvf5TvX
         j+6inpG+zjdaQG2+05eYp0QZAdCY4bCU1+eaqdh/SHpE/oc4CuIYwZ4MNQeJYzf0suil
         Bqhsy5uh5yQU1z5O6SgmNqZWUBvDqoExdLq3teJ/75epoQviTz7a0VpGpS4x6nph3Sg1
         ezT8t6JsdpaPFRY99LpVGW6L+wFCmSqEAgaPSnnU+3ktS9SjDBrr5Pos8VssjOW7PklT
         B/A4hA0/73vscDzaojNWoN1GgZeaV9VS3AgjnvECDp9v7G0+BgW9O2UOlIKC+jG5V5FU
         JVmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735598; x=1797340398;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qPfV3G3CmdfFVJdV/VMLVhYlU1yg1Y5DafsdcsnY1IU=;
        b=AfgwgnC6RWNeDIHBBXpmeAu96SWmwLDmZXv6kKx/9PHkIO3/hxi5iyP0IrzxGCib5H
         F2aWyo2VUjnLoKCrupkMAjnl34q7/Ulq+D14Vo+apo88ARtIQMpFXqaoOFDmrTwdQ2P0
         C5jiLqV/eQpRcaV8wHKOtvjWXf6RiupQ+BMCkBh0+eciqvJOK0CgD5xHXVkZlAvNAHZc
         SLL+TKjvbzsjj1kpUjMT5GKGtbucSoUn/rSKv+ozQCiTsL8+thOO1M/F138b5YX2n8As
         00XU6Lfq+RbrF16q9r8gyG+pfdcekp07YVWOVKjKKbVctZU/pS07QpXw/WqMSIU18ahx
         5tLQ==
X-Gm-Message-State: APuU4Z/9K6vPt5IeHzXzkMUWEa6DKJL7bBzdfnedgHBqYkZ3PqvSJb0J
	qSDgMf7DWq1ngjS7OxJUj+GMqg5rcSzhYT3Py1BG6m7LsCFe32WKLl5trs9ez1Sc
X-Gm-Gg: AZFdTZdJVqj/0sGpBLsFBP5SWv4ymeAgQPmcbY/sxDX4ZQcDxUrLV3zakbzwBF0Yls/
	pxQOjTbVSeF3mUwA5s+/INHaovBbtQJLd6GbTbNFxaX/6JivbMrhHr/6CtaRzdZvz9VQMce4hop
	/DtngwWQ4XTBIdSENM/zUh+lOs4Iye56LawrfMVJBMitQp7aTF0/Dh3handWEXUmCOk7a0VfuRY
	02VY7YoDtSwzlTmXBBL37eib8PQuPG5fw+JYVbcoNnnFFn2EvXT5PpR3wGjX8zr/WnB8Lh2DB/G
	48dP7QfwzQh1Fx0cJrmT0cTRXW1jASTCzAJrXm8DzVMwgCmWFqqKVcS9cfojKy3x//9BDtbzReD
	o5X3AhsyFo9d1IMGm/49FcvlqtNMc7hhjcNgAIGJcn8Bj805AsA/dRLt2LUZInaPNWTK6aewKAy
	dHvJYdQiUbeWqISh7/b+VatbjQ3wIb6OMZdCy2KdWWCJIZ4CtIrz0Y3tbGTL2obv2n4FvMr8Vyl
	Vhy/YyR4YCAtaR4K3KV1xh/MoKz3OfusWeng1oQVGNORqru6kWCKD8sgJ3d56AbIFsGfFcHIF23
	bGUeZ7jaIrUlewByqZWiA2iLOrRxPOptf6AktX+YqCOmZDe5vQ==
X-Received: by 2002:a05:600c:6c05:b0:4bb:b39d:d447 with SMTP id 5b1f17b1804b1-4bbf10a4ec3mr149194985e9.1.1796735597824;
        Tue, 08 Dec 2026 05:13:17 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3bd:7300:723c:1eeb:d8a5:a057])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07c52957sm51694305e9.2.2026.12.08.05.13.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:13:17 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v4 3/7] Bluetooth: hci_event: Keep a periodic instance after its timeout
Date: Tue,  8 Dec 2026 14:12:57 +0100
Message-ID: <20261208131301.362874-4-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208131301.362874-1-rolandschober1968@gmail.com>
References: <20261208131301.362874-1-rolandschober1968@gmail.com>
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

An advertising instance can have a timeout, which the controller is
given as the duration of the advertising set. When it ends, the
controller sends LE Advertising Set Terminated and the instance is
freed.

The controller only ends the advertising of the set, though: the set
stays, and periodic advertising on it goes on until the host disables
it. With the instance freed nothing stops that train any more, the
set cannot be removed or cleared while it runs, and a BIG which uses
the instance loses it.

Keep an instance whose periodic advertising is enabled instead: its
train, and a BIG on it, go on and can be stopped as before, with
Remove Advertising or by closing the BIG. The instance is marked as
expired, and what enables advertising again by itself leaves an
expired instance alone: hci_schedule_adv_instance_sync() does not make
it the current instance, hci_start_ext_adv_sync() does not set up its
set, whose train runs, and hci_enable_ext_advertising_sync() does not
enable it for another timeout. This covers Set Advertising off,
resuming after a pause and the refreshes of the current instance. If
the expired instance is the current one, those refreshes go to global
advertising again while that is on, as they do once an instance is
freed; otherwise they do nothing. Powering off removes the instance,
as it does any instance with a timeout.

Adding the instance again clears the mark, and so does Add Extended
Advertising Data for it once its data is set; if that command cannot
enable the advertising, the instance is expired as before. A BIG which
takes the instance clears the mark as well. It disables the
advertising of the instance first: a timeout which ends while the
instance is turned into periodic advertising would mark it as expired
otherwise, and the BIG would start without advertising.

No Advertising Removed is sent for a kept instance. Over MGMT alone an
instance is not periodic before the commands which follow in this
series; today this is an instance which a BIG shares with MGMT.

Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/hci_core.h |  1 +
 net/bluetooth/hci_core.c         |  1 +
 net/bluetooth/hci_event.c        | 26 +++++++++++++++++++---
 net/bluetooth/hci_sync.c         | 38 ++++++++++++++++++++++++++++++--
 net/bluetooth/mgmt.c             | 25 ++++++++++++++++++++-
 5 files changed, 85 insertions(+), 6 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index ebe6c8e1e346..7ee03ab0bb10 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -244,6 +244,7 @@ struct adv_info {
 	bool	pending;
 	bool	periodic;
 	bool	periodic_enabled;
+	bool	expired;
 	__u8	mesh;
 	__u8	instance;
 	__u8	handle;
diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 024960e9af66..2b0c4c213be9 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -1844,6 +1844,7 @@ struct adv_info *hci_add_adv_instance(struct hci_dev *hdev, u8 instance,
 
 	adv = hci_find_adv_instance(hdev, instance);
 	if (adv) {
+		adv->expired = false;
 		memset(adv->adv_data, 0, sizeof(adv->adv_data));
 		memset(adv->scan_rsp_data, 0, sizeof(adv->scan_rsp_data));
 		memset(adv->per_adv_data, 0, sizeof(adv->per_adv_data));
diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index 98070f5e8285..b5b016b86a30 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -6736,10 +6736,30 @@ static void hci_le_ext_adv_term_evt(struct hci_dev *hdev, void *data,
 		if (!adv)
 			goto unlock;
 
-		/* Remove advertising as it has been terminated */
 		instance = adv->instance;
-		hci_free_adv_instance(hdev, adv);
-		mgmt_advertising_removed(NULL, hdev, instance);
+
+		if (adv->periodic_enabled) {
+			/* The controller only ends the advertising of the set:
+			 * its periodic advertising goes on, and a BIG with it.
+			 * Keep the instance, so that both can still be stopped,
+			 * and mark it so that it is not advertised again by
+			 * itself.
+			 */
+			adv->enabled = false;
+			adv->expired = true;
+
+			/* What refreshes the current instance goes to global
+			 * advertising again, as it does when the instance is
+			 * freed.
+			 */
+			if (hdev->cur_adv_instance == instance &&
+			    hci_dev_test_flag(hdev, HCI_ADVERTISING))
+				hdev->cur_adv_instance = 0x00;
+		} else {
+			/* Remove advertising as it has been terminated */
+			hci_free_adv_instance(hdev, adv);
+			mgmt_advertising_removed(NULL, hdev, instance);
+		}
 
 		list_for_each_entry_safe(adv, n, &hdev->adv_instances, list) {
 			if (adv->enabled)
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 79b346b6b5a4..3af351fd59fd 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -1759,8 +1759,11 @@ int hci_enable_ext_advertising_sync(struct hci_dev *hdev, u8 instance)
 			hci_dev_unlock(hdev);
 			return -EINVAL;
 		}
-		/* If already enabled there is nothing to do */
-		if (adv->enabled) {
+		/* If already enabled there is nothing to do, and an instance
+		 * whose advertising has timed out stays as it is until it is
+		 * added again.
+		 */
+		if (adv->enabled || adv->expired) {
 			hci_dev_unlock(hdev);
 			return 0;
 		}
@@ -1805,8 +1808,21 @@ int hci_enable_ext_advertising_sync(struct hci_dev *hdev, u8 instance)
 
 int hci_start_ext_adv_sync(struct hci_dev *hdev, u8 instance)
 {
+	struct adv_info *adv;
+	bool expired;
 	int err;
 
+	/* Leave the set of an instance whose advertising has timed out as it
+	 * is: its periodic advertising goes on.
+	 */
+	hci_dev_lock(hdev);
+	adv = instance ? hci_find_adv_instance(hdev, instance) : NULL;
+	expired = adv && adv->expired;
+	hci_dev_unlock(hdev);
+
+	if (expired)
+		return 0;
+
 	err = hci_setup_ext_adv_instance_sync(hdev, instance);
 	if (err)
 		return err;
@@ -2044,6 +2060,15 @@ int hci_start_per_adv_sync(struct hci_dev *hdev, u8 instance, u8 sid,
 	hci_disable_per_advertising_sync(hdev, instance);
 
 	if (instance) {
+		/* Disable the advertising of an instance which exists before
+		 * it is turned into periodic advertising: a timeout which
+		 * ends meanwhile would mark the instance as expired, and its
+		 * advertising would not be enabled below.
+		 */
+		err = hci_disable_ext_adv_instance_sync(hdev, instance);
+		if (err && err != -EINVAL)
+			return err;
+
 		hci_dev_lock(hdev);
 
 		adv = hci_find_adv_instance(hdev, instance);
@@ -2063,6 +2088,7 @@ int hci_start_per_adv_sync(struct hci_dev *hdev, u8 instance, u8 sid,
 
 			/* Turn it into periodic advertising */
 			adv->periodic = true;
+			adv->expired = false;
 			adv->per_adv_data_len = data_len;
 			if (data)
 				memcpy(adv->per_adv_data, data, data_len);
@@ -2389,6 +2415,14 @@ int hci_schedule_adv_instance_sync(struct hci_dev *hdev, u8 instance,
 		return -ENOENT;
 	}
 
+	/* An instance whose advertising has timed out is not advertised
+	 * again by itself.
+	 */
+	if (adv->expired) {
+		hci_dev_unlock(hdev);
+		return 0;
+	}
+
 	/* A zero timeout means unlimited advertising. As long as there is
 	 * only one instance, duration should be ignored. We still set a timeout
 	 * in case further instances are being added later on.
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 7f50f81629cf..c97b34ea1f1a 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -9655,6 +9655,8 @@ static int add_ext_adv_data_sync(struct hci_dev *hdev, void *data)
 	struct mgmt_pending_cmd *cmd = data;
 	struct mgmt_cp_add_ext_adv_data *cp = cmd->param;
 	u8 instance = PTR_UINT(cmd->user_data);
+	struct adv_info *adv;
+	bool expired = false;
 	int err;
 
 	if (ext_adv_capable(hdev)) {
@@ -9666,7 +9668,28 @@ static int add_ext_adv_data_sync(struct hci_dev *hdev, void *data)
 		if (err)
 			return err;
 
-		return hci_enable_ext_advertising_sync(hdev, cp->instance);
+		/* The command also advertises again an instance whose
+		 * advertising has timed out.
+		 */
+		hci_dev_lock(hdev);
+		adv = hci_find_adv_instance(hdev, cp->instance);
+		if (adv) {
+			expired = adv->expired;
+			adv->expired = false;
+		}
+		hci_dev_unlock(hdev);
+
+		err = hci_enable_ext_advertising_sync(hdev, cp->instance);
+		if (err && expired) {
+			/* Not advertised again: still expired */
+			hci_dev_lock(hdev);
+			adv = hci_find_adv_instance(hdev, cp->instance);
+			if (adv)
+				adv->expired = true;
+			hci_dev_unlock(hdev);
+		}
+
+		return err;
 	}
 
 	return hci_schedule_adv_instance_sync(hdev, instance, true);
-- 
2.47.3

