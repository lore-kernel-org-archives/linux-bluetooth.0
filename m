Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796177222;
	b=bjTlMyZ+pDLpOu1e1pMPgamDl04uvjP3TjtQOIUDvWm+0ZaR5fW0TX6dtPw/zVX4Uknl
	 in3sVQATx9cjikfHb5rioEpxJmoyrzAyd65O72+6VERPwJtrkkuiOaeNZ/TByf5fvT1mZ
	 QAmZRL3bHoA8EGgOtHoioDLkH0vGa3VHFFxh929jJzQxBnuNOu+rgH2XtXPMe6MbpvyuY
	 kVQLa18aPdGz3CmU6U16WdHVujJDlaqUHlNVH1/ANy3XBzShhPD7GPkMZ0qIrUkWSwRlA
	 +hCaesbrYBWfB+1nYYz8N/ph+E5e9z8M88IEXziHKEJj5C3hjQjJBrduvaolzwfxlGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796177222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=IBlecaaGP84RCszXG247ZYvQ+0t+ZpfdKblU8/o3YIs=;
	b=mKzMFKLQAZ1XqWjryaOAi/bFSynTGpZiSV9UqOo3U0BVd8ZwYMOH+iuMrcYCQfi7FZe8
	 e9xOvgmoq5IAdDXtMKA52y1TQ4WRLH3g0/zt0mfdWUB1+3lxaviyalH9bosFYypTRVt/7
	 H/MtWCL30pnrRt+U6ZnfrmZKRedw3+63qn6GffIF7NdPinCPvDChAFPXICCIkhoJ8gI7i
	 9iKPhBJtdjWc/cYgoJ+8qiWGhIyGw9Q/fvtO0SFZQVExVmWRdMLaoBFL/Fv18VAEUjMVF
	 M3S3ptulQCEEsa/26z5fZMQb0PTaGFxAOw35vlvd+AwlUKbHomqBKbwA5QadZrzBIKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rwejhjjg;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF0C606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 02:07:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADF0C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rwejhjjg
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1a2761c69fbso21258095c88.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 18:07:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796177221; x=1796782021; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IBlecaaGP84RCszXG247ZYvQ+0t+ZpfdKblU8/o3YIs=;
        b=RwejhjjgN3okhBEo65hXhkhz+tRpcOmt1zPMSohkfmqAQAXY4UfNtGvE3gAJt7SNUl
         L80kZNxwJJa8Z2tb3ByHTuOxa/tNpBeKWLHwScoTZThzIgsBg/5K/fXX9Ng9/qDMHbA4
         C+bckOvEWbwL4zYXVLmC7OVds4sfUz2Co/wIbM1GeMa8X0WMdvsYV0MBEGtFMYcNkvH5
         8Wo/8na4e5F2oSor679/9wIqrXvXSLyQw4RVehDgLehBGqrLA3C2qFsOHdBe78Syds+f
         PJifcLEswDQu1JJI7h16nYObdImESj8g0djxpY+yVosdKQRFCG+2ZS20cYvk4kA9EV6E
         YBgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796177221; x=1796782021;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IBlecaaGP84RCszXG247ZYvQ+0t+ZpfdKblU8/o3YIs=;
        b=v6DcReVCErTFsYtiNXpZWEgDJTUDvNSysK30p0GBXVaFouv+EiPF0PT2SeI+sicGN2
         wnZQ4a1lQz5bBrBH6KcOum2lsY1maLGLH9lkfW8k87ulPYufyj86Eznrb/jqourvwEDb
         bMEWXhn9RuF7fsE8A1rvqXMbGFwEiZ7Fqr970PtxfCbAO/QZ08wUJwdXz+nhwdJnpI0c
         Bdyb261ULW+c61IAzxkmOHQJS5if00Lq479WgEZ+zni2igJxAcRmACwCC36H/gYHR8Jc
         ukZYQgcnFPytQHNjYWRxuD1sbhf0I2dOUy4JQ/q+H90SAwfqJQf0kH9n729k50orUguf
         ZU3w==
X-Gm-Message-State: APuU4Z+uJfshYUa0+CM/ItWZOw/93it59RA/jcANZv9GLOqm/TyYXO/C
	wMachLMlVW6z3fEfqpNSBMFyldTizDTD1Dv9Fd8O0dchGVRYMYgSphGP
X-Gm-Gg: AZFdTZeOEVWmMjSpMReCAUr57J+senyYEhUNI5CuWF8Jq6wuPRVs90oLWl3xBD1XURE
	mM1PGoBjawAVmDQLpfUEvEmHFQR5qGLe1DAMwJLAbUOmE3poMxEC5hURkbfUjXJUBuu3amQ38qS
	0VbiQRocZKZBXt2+cpgHZbJX7jC0jlC+pUK0j/oNEJextbLTcShhrv79vRzaW2WobboXisuVSzw
	/v4wyiPrK7YpYFdU0rD/jYOszp3e1xhNUO+soGvTzhqHZ4mxstEgH8rehasrPo9CeqoGQ/pG9NF
	EnDK35HzyVThxFp4sU/M724kkHlY7oCQqLGylcKI1u3DmsuWT6VjtSSjABpAmuZV0M/NrEwPKRx
	bRKD9lU7RZJ6j3q8Iit8XaXO+O1OtopOvbT733VuTWLiHjEZVpnPCY/mO1vV/gXRc4Yjs4Ni8ve
	ziIsX9SlYIBx4f9NaG2pH4qmAe4SdZz4XdyhbrHCah+RQTOC5rLlhWPfuFaYAf5wocyP+jQF1x+
	nzfGqgf/kqZ1Co4ZBkOJjks708j29dl0G42cABj1ULu53vgyJnWaHw9yWUSfvtd4P+29weC2sFd
	gA5ezTo0aE0v4hY2exvdeeyTF0OoCyxAHQM=
X-Received: by 2002:a05:7300:6d03:b0:375:b560:a323 with SMTP id 5a478bee46e88-3856c0ce045mr53149054eec.1.1796177220684;
        Tue, 01 Dec 2026 18:07:00 -0800 (PST)
Received: from [192.168.45.62] ([218.48.198.193])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386b9bdafb5sm79830154eec.9.2026.12.01.18.06.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 18:07:00 -0800 (PST)
From: "Baek Kyu, Kim" <pocj8ur4in@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org
Subject: [PATCH] Bluetooth: mgmt: disable discoverable work before device lock
Date: Wed, 02 Dec 2026 11:06:58 +0900
Message-ID: <179617721839.586907.4422760289421892430.c265-bluetooth@gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: 7bit

mgmt_index_removed() synchronously cancels discov_off while its callers
hold hdev->lock. The delayed work also takes hdev->lock, so index removal
can wait for a worker that is waiting for the remover's lock.

Drain the work before taking hdev->lock. Keep it disabled across index
removal so another management command cannot requeue it between the
cancellation and the lock acquisition. Re-enable it under hdev->lock
after temporary configuration and user-channel transitions; leave it
disabled during unregister.

Use a locked precheck to skip draining work when a configuration
request cannot remove the index, including unchanged options.

Signed-off-by: Baek Kyu, Kim <pocj8ur4in@gmail.com>
---
On arm64 QEMU/KVM, an instrumented baseline stalled during index
removal while discov_off waited for hdev->lock. The changed kernel
completed teardown. Test-only virtual-controller setup exercised both
configuration transitions and user-channel bind; attempted requeues
were blocked while the work was disabled. Unchanged configuration
requests left it enabled. Normal discoverable timeout and user-channel
tests passed. No physical controller was tested.

 net/bluetooth/hci_core.c |  3 +++
 net/bluetooth/hci_sock.c |  7 +++++++
 net/bluetooth/mgmt.c     | 34 +++++++++++++++++++++++++++++++---
 3 files changed, 41 insertions(+), 3 deletions(-)

diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 255005916f37..ced6996aa1b4 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -2778,6 +2778,9 @@ void hci_unregister_dev(struct hci_dev *hdev)
 	if (!test_bit(HCI_INIT, &hdev->flags) &&
 	    !hci_dev_test_flag(hdev, HCI_SETUP) &&
 	    !hci_dev_test_flag(hdev, HCI_CONFIG)) {
+		if (hci_dev_test_flag(hdev, HCI_MGMT))
+			disable_delayed_work_sync(&hdev->discov_off);
+
 		hci_dev_lock(hdev);
 		mgmt_index_removed(hdev);
 		hci_dev_unlock(hdev);
diff --git a/net/bluetooth/hci_sock.c b/net/bluetooth/hci_sock.c
index 3da994d1fe65..098373d14b44 100644
--- a/net/bluetooth/hci_sock.c
+++ b/net/bluetooth/hci_sock.c
@@ -1208,6 +1208,7 @@ static int hci_sock_bind(struct socket *sock, struct sockaddr_unsized *addr,
 	struct sock *sk = sock->sk;
 	struct hci_dev *hdev = NULL;
 	struct sk_buff *skb;
+	bool discov_disabled = false;
 	int len, err = 0;
 
 	BT_DBG("sock %p sk %p", sock, sk);
@@ -1329,8 +1330,14 @@ static int hci_sock_bind(struct socket *sock, struct sockaddr_unsized *addr,
 			goto done;
 		}
 
+		discov_disabled = hci_dev_test_flag(hdev, HCI_MGMT);
+		if (discov_disabled)
+			disable_delayed_work_sync(&hdev->discov_off);
+
 		hci_dev_lock(hdev);
 		mgmt_index_removed(hdev);
+		if (discov_disabled)
+			enable_delayed_work(&hdev->discov_off);
 		hci_dev_unlock(hdev);
 
 		err = hci_dev_open(hdev->id);
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index e6876c76ca24..9156888c5f29 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -8588,7 +8588,8 @@ static int set_external_config(struct sock *sk, struct hci_dev *hdev,
 			       void *data, u16 len)
 {
 	struct mgmt_cp_set_external_config *cp = data;
-	bool changed;
+	bool discov_disabled = false;
+	bool changed, configured;
 	int err;
 
 	bt_dev_dbg(hdev, "sock %p", sk);
@@ -8606,6 +8607,19 @@ static int set_external_config(struct sock *sk, struct hci_dev *hdev,
 				       MGMT_STATUS_NOT_SUPPORTED);
 
 	hci_dev_lock(hdev);
+	changed = cp->config != hci_dev_test_flag(hdev, HCI_EXT_CONFIGURED);
+	configured = cp->config &&
+		(!(hci_test_quirk(hdev, HCI_QUIRK_INVALID_BDADDR) ||
+		   hci_test_quirk(hdev, HCI_QUIRK_USE_BDADDR_PROPERTY)) ||
+		 !!bacmp(&hdev->public_addr, BDADDR_ANY));
+	/* Drain the work only if this request may remove the index. */
+	if (changed && hci_dev_test_flag(hdev, HCI_UNCONFIGURED) == configured &&
+	    hci_dev_test_flag(hdev, HCI_MGMT)) {
+		hci_dev_unlock(hdev);
+		disable_delayed_work_sync(&hdev->discov_off);
+		discov_disabled = true;
+		hci_dev_lock(hdev);
+	}
 
 	if (cp->config)
 		changed = !hci_dev_test_and_set_flag(hdev, HCI_EXT_CONFIGURED);
@@ -8636,6 +8650,8 @@ static int set_external_config(struct sock *sk, struct hci_dev *hdev,
 	}
 
 unlock:
+	if (discov_disabled)
+		enable_delayed_work(&hdev->discov_off);
 	hci_dev_unlock(hdev);
 	return err;
 }
@@ -8644,7 +8660,8 @@ static int set_public_address(struct sock *sk, struct hci_dev *hdev,
 			      void *data, u16 len)
 {
 	struct mgmt_cp_set_public_address *cp = data;
-	bool changed;
+	bool discov_disabled = false;
+	bool changed, configured;
 	int err;
 
 	bt_dev_dbg(hdev, "sock %p", sk);
@@ -8662,6 +8679,16 @@ static int set_public_address(struct sock *sk, struct hci_dev *hdev,
 				       MGMT_STATUS_NOT_SUPPORTED);
 
 	hci_dev_lock(hdev);
+	changed = !!bacmp(&hdev->public_addr, &cp->bdaddr);
+	configured = !hci_test_quirk(hdev, HCI_QUIRK_EXTERNAL_CONFIG) ||
+		hci_dev_test_flag(hdev, HCI_EXT_CONFIGURED);
+	/* Drain the work only if this request may remove the index. */
+	if (changed && configured && hci_dev_test_flag(hdev, HCI_MGMT)) {
+		hci_dev_unlock(hdev);
+		disable_delayed_work_sync(&hdev->discov_off);
+		discov_disabled = true;
+		hci_dev_lock(hdev);
+	}
 
 	changed = !!bacmp(&hdev->public_addr, &cp->bdaddr);
 	bacpy(&hdev->public_addr, &cp->bdaddr);
@@ -8688,6 +8715,8 @@ static int set_public_address(struct sock *sk, struct hci_dev *hdev,
 	}
 
 unlock:
+	if (discov_disabled)
+		enable_delayed_work(&hdev->discov_off);
 	hci_dev_unlock(hdev);
 	return err;
 }
@@ -10105,7 +10134,6 @@ void mgmt_index_removed(struct hci_dev *hdev)
 	/* Cancel any remaining timed work */
 	if (!hci_dev_test_flag(hdev, HCI_MGMT))
 		return;
-	cancel_delayed_work_sync(&hdev->discov_off);
 	cancel_delayed_work_sync(&hdev->service_cache);
 	cancel_delayed_work_sync(&hdev->rpa_expired);
 
-- 
2.55.0

