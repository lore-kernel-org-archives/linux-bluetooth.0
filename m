Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277252;
	b=FqxzUOWI4vket2UQIblOfcp8uT9k5Dt1cF0fqNc0pmyULS3CyX0TIGZ8q97liOQhAGKn
	 P3/vDDgy4jG1zfcz0nCvHzFSAiE0o4sLZVl8L3a0Rva+lMg495LoH09WPuOLAHuAL3i77
	 nJxoDsBKhWJNh1W6MNjTrSTfklz8W45JH5WcOmK+cqjuhJ/5ac9M6X5JK0y6LVsnHCnpw
	 JC+IU9LMBhgrSoUtS2I3f8bj0vcZfv+3p4ZI+KUQ8EUYlk00wBcUs9RLgvdLq1ro/Cmg4
	 fyr+bA1xHss2nn4F64pFctmCphu8CJoaJQVlfUu5voRlxfiD4rkVeN0LzDpv90A8iQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ath8U//xi+qIBmNxEfvPgw1uZJEOjDrW9Ti+dS5ERpk=;
	b=bQYfcD0raXK/qv1wBIsF2OusUL+vuVssIFDLDf8HcJVCOV2/yUUGeMyJaDwu5sxYA9KT
	 m4HlfOCdSmmyg9GQWWb4n9QREsfQebijlR4Z9dXJ3Z3OROZFhbtKXicFkIK9dH4tfis0C
	 o0gWLO4oBuACuXIZT9rc6J3ryf4lh3Be+ECoxe6XHCZcSNxL8oPYhmIkimJmPT0zg+kPF
	 Pk3PECpUYc2pTivTKOph82FUrKXClzS/pkZsMtiOAKNd1UcgeHht/OUMTSI0vPHUjCx2L
	 RLKUU20YQlyf5/fsq2rL74wlSIbS5txCJurw0hH1yh/4y+/Kqt5Ozpv+EYyszOk6JzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iGh3HDat;
	arc=none smtp.remote-ip=209.85.217.47
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com [209.85.217.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A31E606A31F
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 19:40:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A31E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iGh3HDat
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-7d2bf046ceaso2124331137.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 11:40:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797277251; x=1797882051; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ath8U//xi+qIBmNxEfvPgw1uZJEOjDrW9Ti+dS5ERpk=;
        b=iGh3HDateCKXHA/JfwiFrDTKIcC35eRIHLd9ECsPxvI1fYK0QPiHL809Pbl2kLOcpI
         O88ByA9r8wmIQcX3SkCQYopYoyOPHvqfpQ4Mf/8dosFh2i6N7fAQ8VQ7p/iQR0YAaLXo
         CPV+7l1T/FD1BdIjsSARPv2Yolab3FYfD6dZveFjpnhVsExoe++dgst/fQq/bmMKftIb
         zv6CUrTPPI+v+ifm4NpLiu+VghDTbYTxZrA9iU1XmMIRHeJNvqYL8Wvy21vz616sPtth
         SDpaqYT8H0oWGdGS2WzpLiazu0MtwX77v4P4gCVsEI+TJWheBX8Uy6uiBxCaLt8gXe7k
         dySQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797277251; x=1797882051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ath8U//xi+qIBmNxEfvPgw1uZJEOjDrW9Ti+dS5ERpk=;
        b=LEhO48Dh/ry08+wcyorA9aHLw3xuW3WyDsxDwDMKSfpsCKJtZ1nIlgBitJnvokZfRj
         q7UkpYguo8RrZPSeY4+2bOqJin5slPW3y3GcBB/SblhO1cjhSKWf8BGK65/FC+MjJRwt
         87NPACCZaCI5g/56dSMf7WSczy2XnYJLGm0cKFgouv4Aj7Q1YH0dmgLsxp27/XOfoJUY
         3wkVcT4ChMWDe5FLu3UojJ9vzgtLaH8d9x9P47HZJs6rcEjeHsk0VSbhxqIz3gfa/11d
         bFsehTfAalkLrrVfFh5aenDzq91eg0E9GoPiFIlQUbHRgjUpjB/KuU4NvMLEztF04TTM
         AJdw==
X-Gm-Message-State: AB4q+uHM/MYtWJjF1dlKjT/EDldRznNa6qDv/bbsTMHo4O5yVLTwYiNo
	kGCIpas696v+BXeTZZJZkIFgG6noIFk5e+7tCXfg6JOXh//LFOgyADDWT2b6lk2E
X-Gm-Gg: AZFdTZfE9lUYPAHHNPa/x6czDYV3fP/94yXLTHRIgaikSQrq0rqLZTKC65DTKI/omnZ
	DPYr4Xr/IymlOtRUUrPxZYoFXCnmVFtGEFg3jkaxWJp+bGAIKhNin+r92qLlNIh9sRTQMszwRl+
	mb8cwb5nBFonHaBgv1YX+3gnF3kI1IuRyJlUDdNsOhS+jnLqBsOhpRQa7+XzvlTbd7g88QVNUbx
	+gDeP03ezYF7t+3h4VJsNfkf+hSNuQMpiMa8A9BpwvnwOz5NMM9O5saatY9iZ9jyLgxCcPSszNy
	UQ/JdqKFZ1M/6rNyYPsf0DSBC4k687txSQTwH5hCTcN/gbDZA039Fgq8NXMOvh6M9ldgfb6xXj0
	3Z3gKXLa8VFCblgAN6LfU7tg4Nasfu7cY2r074H/7xzWLenqCK/5EDEQ0tQFepTZUyANCDKmlwH
	KW5Uc8Wp4P+PVklxmg68zXERha9DirunzzO1ZR6ZMoRiyRb2d+Yyzi+SlnS2SwUN1rq6OpeKoQ0
	fiBXo11wA/so+9P3Ctr52Aip/hYWEUwqpd9nUMhC42lr1bI2SXtpHq41jxFYCWVpSUCmeEsTdY3
	KBeIl/rZyNhme1yIOvDy8pNzp7Hnw3wHzmv3Vx2t6DyyAwGq8W1GuhJ32hsQxzoQYPVuqY52RK7
	LmTymx8PWKzZYgUgqlE644FCDdVLd3Pu3iQkC40jW1vvSy0RN9QZcJNB/zi2IAHJHYmG4oEzfJc
	Zw
X-Received: by 2002:a05:6102:8091:b0:7d2:c903:515d with SMTP id ada2fe7eead31-7db88c878ddmr4627036137.7.1797277250742;
        Mon, 14 Dec 2026 11:40:50 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d8112sm2408098241.10.2026.12.14.11.40.49
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:40:50 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v15 1/3] Bluetooth: MGMT: Fix discoverable timeout not disabling Inquiry Scan
Date: Mon, 14 Dec 2026 14:40:37 -0500
Message-ID: <20261214194039.1187754-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214194039.1187754-1-luiz.dentz@gmail.com>
References: <20261214194039.1187754-1-luiz.dentz@gmail.com>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

discov_off() queues set_discoverable_sync() with no pending command,
which since the commit below fails the mgmt_pending_listed() check and
returns -ECANCELED. HCI_DISCOVERABLE is cleared and New Settings is
emitted, but Write Scan Enable is never sent, so the controller keeps
Inquiry Scan enabled and remains discoverable once the timeout expires.

Queue the timeout update without requiring a pending command. Drop it
on power-off. If suspend interrupts or defers it, retry before resuming
scanning, which can itself restart advertising. Cache legacy advertising
data only after a successful write so the retry reaches the controller.

Restore advertising set zero first so limited privacy can change its
address before another set enables advertising.

Fixes: 302a1f674c00 ("Bluetooth: MGMT: Fix possible UAFs")
Assisted-by: OpenCode:claude-opus-5.5
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 include/net/bluetooth/hci_core.h |  1 +
 net/bluetooth/hci_sync.c         | 52 +++++++++++++++++++++++---------
 net/bluetooth/mgmt.c             | 22 ++++++++++++--
 3 files changed, 58 insertions(+), 17 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index a5a759e8f257..eee49aa1f93c 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -562,6 +562,7 @@ struct hci_dev {
 	enum suspended_state	suspend_state;
 	bool			scanning_paused;
 	bool			suspended;
+	bool			discov_update_pending;
 	u8			wake_reason;
 	bdaddr_t		wake_addr;
 	u8			wake_addr_type;
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index ece4d8e44713..7f94c1e0a91a 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -1446,6 +1446,7 @@ static int hci_set_adv_data_sync(struct hci_dev *hdev, u8 instance)
 {
 	struct hci_cp_le_set_adv_data cp;
 	u8 len;
+	int err;
 
 	memset(&cp, 0, sizeof(cp));
 
@@ -1462,13 +1463,16 @@ static int hci_set_adv_data_sync(struct hci_dev *hdev, u8 instance)
 	    memcmp(cp.data, hdev->adv_data, len) == 0)
 		return 0;
 
+	cp.length = len;
+	err = __hci_cmd_sync_status(hdev, HCI_OP_LE_SET_ADV_DATA,
+				    sizeof(cp), &cp, HCI_CMD_TIMEOUT);
+	if (err)
+		return err;
+
 	memcpy(hdev->adv_data, cp.data, sizeof(cp.data));
 	hdev->adv_data_len = len;
 
-	cp.length = len;
-
-	return __hci_cmd_sync_status(hdev, HCI_OP_LE_SET_ADV_DATA,
-				     sizeof(cp), &cp, HCI_CMD_TIMEOUT);
+	return 0;
 }
 
 int hci_update_adv_data_sync(struct hci_dev *hdev, u8 instance)
@@ -3031,26 +3035,34 @@ static int hci_resume_advertising_sync(struct hci_dev *hdev)
 	if (ext_adv_capable(hdev)) {
 		u8 ids[U8_MAX];
 		size_t i, n;
+		int ret;
+
+		/* Update the limited privacy address before another set
+		 * enables advertising and defers the random address change.
+		 */
+		if (hci_dev_test_and_clear_flag(hdev, HCI_LE_ADV_0)) {
+			if (hci_dev_test_flag(hdev, HCI_LIMITED_PRIVACY))
+				err = hci_start_ext_adv_sync(hdev, 0x00);
+			else
+				err = hci_enable_ext_advertising_sync(hdev,
+								      0x00);
+		}
 
 		n = adv_instance_list_copy(hdev, ids);
 
 		/* Call for each tracked instance to be re-enabled */
 		for (i = 0; i < n; i++) {
-			err = hci_enable_ext_advertising_sync(hdev,
-							      ids[i]);
-			if (!err)
+			ret = hci_enable_ext_advertising_sync(hdev, ids[i]);
+			if (!ret)
 				continue;
 
+			if (!err)
+				err = ret;
+
 			/* If the instance cannot be resumed remove it */
 			hci_remove_ext_adv_instance_sync(hdev, ids[i],
 							 NULL);
 		}
-
-		/* If current advertising instance is set to instance 0x00
-		 * then we need to re-enable it.
-		 */
-		if (hci_dev_test_and_clear_flag(hdev, HCI_LE_ADV_0))
-			err = hci_enable_ext_advertising_sync(hdev, 0x00);
 	} else if (hdev->cur_adv_instance) {
 		/* Schedule for most recent instance to be restarted and begin
 		 * the software rotation loop
@@ -6286,6 +6298,7 @@ int hci_dev_close_sync(struct hci_dev *hdev)
 	flush_work(&hdev->tx_work);
 	flush_work(&hdev->rx_work);
 
+	hdev->discov_update_pending = false;
 	if (hdev->discov_timeout > 0) {
 		hdev->discov_timeout = 0;
 		hci_dev_clear_flag(hdev, HCI_DISCOVERABLE);
@@ -6882,9 +6895,12 @@ int hci_update_discoverable_sync(struct hci_dev *hdev)
 			return err;
 
 		/* Discoverable mode affects the local advertising
-		 * address in limited privacy mode.
+		 * address in limited privacy mode, unless advertising is
+		 * paused, e.g. while suspended, as it is then restarted
+		 * when resumed.
 		 */
-		if (hci_dev_test_flag(hdev, HCI_LIMITED_PRIVACY)) {
+		if (hci_dev_test_flag(hdev, HCI_LIMITED_PRIVACY) &&
+		    !hdev->advertising_paused) {
 			if (ext_adv_capable(hdev))
 				err = hci_start_ext_adv_sync(hdev, 0x00);
 			else
@@ -7390,6 +7406,12 @@ int hci_resume_sync(struct hci_dev *hdev)
 	/* Clear any event filters and restore scan state */
 	hci_clear_event_filter_sync(hdev);
 
+	/* Resuming passive scanning can also resume advertising. */
+	if (hdev->discov_update_pending) {
+		hdev->discov_update_pending = false;
+		hci_update_discoverable_sync(hdev);
+	}
+
 	/* Resume scanning */
 	hci_resume_scan_sync(hdev);
 
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 24bab42e28ef..42c395d19548 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -1058,7 +1058,25 @@ static void rpa_expired(struct work_struct *work)
 	hci_cmd_sync_queue(hdev, rpa_expired_sync, NULL, NULL);
 }
 
-static int set_discoverable_sync(struct hci_dev *hdev, void *data);
+static int discov_off_sync(struct hci_dev *hdev, void *data)
+{
+	int err;
+
+	/* The controller may have been powered off meanwhile */
+	if (!hdev_is_powered(hdev))
+		return 0;
+
+	if (hdev->suspended) {
+		hdev->discov_update_pending = true;
+		return 0;
+	}
+
+	err = hci_update_discoverable_sync(hdev);
+	if (err == -EHOSTDOWN)
+		hdev->discov_update_pending = true;
+
+	return err;
+}
 
 static void discov_off(struct work_struct *work)
 {
@@ -1078,7 +1096,7 @@ static void discov_off(struct work_struct *work)
 	hci_dev_clear_flag(hdev, HCI_DISCOVERABLE);
 	hdev->discov_timeout = 0;
 
-	hci_cmd_sync_queue(hdev, set_discoverable_sync, NULL, NULL);
+	hci_cmd_sync_queue(hdev, discov_off_sync, NULL, NULL);
 
 	mgmt_new_settings(hdev);
 
-- 
2.56.1

