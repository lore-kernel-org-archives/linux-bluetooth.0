Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798200948;
	b=RaCECdn7iCJbROwrbku2Spfp5YrQ5NmEa9p8Vw4tOH7Bg59lOf4/Xbzq/y8X3qVCjysj
	 xGMmCsLSjR+9ObG64QxerFedXwL5WBOFjY4KjKnANcV8d9bYZ3nGYmvG3Pql/PMWN+j3J
	 QmT3iMScEw1HSRRxSvXjSf+jrbEIwCGPbwJl7zV2NL5m3F48kDOO+/R5kQjfoUU6XlgvH
	 DkurSzK6U9q2HxJK8q2JfRNET45rVS2+vH3t+o9mtLJhlQSQdM7hv8I+DegpbGFaD5HMM
	 cYrROs26Nj+ZwyGyQbw3qmWANoDuyD8NbrDutDVyQnZj+eAx8wjKp2xMDLn/HbKiWkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798200948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FjnAGuyHJ7VUyec0f/CrW5BayEiQSZZBZG3cyB3IBG8=;
	b=dwqh8yU3MXgQTcDlYYMEntDyK3C8GTiTHZRAfZX0eQ8bjQem4iTCdY9IK9IVHB0QXOfj
	 u4rWmQDFoa1N+QDlEhI1UafdtwHFAeq5VV9mTIkKy9NC1n7Ghy+y4crXBrrw/BRZy9MHq
	 4bRhUWH59zFznFdnF7FRZNghGYnR5RnXwudLMHezzvW5vjdASslkxRLQGhRTh2M+NpvUw
	 zckcUQbI52y2HwpAkjIM18YT7vMlLlzjmfJIfMAueUhReDSKRY3P5e9puI9GzboSOYtv6
	 ha+lUTEgF8P6NzK3J2YOtKckZvUC+CmnNa231fbpdfsHJ3GOhKcnEg+BXdwLPO+XNIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ib/8SVXq";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A56F606A322
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 12:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A56F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ib/8SVXq
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ef47a892afso401119f8f.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 04:15:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798200947; x=1798805747; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FjnAGuyHJ7VUyec0f/CrW5BayEiQSZZBZG3cyB3IBG8=;
        b=ib/8SVXq2VxAZIA5bhe10GpT+JQc9+6xHRMUqECptHs+fOxCmWh+TVfZhA7UyqSzbO
         By/417FI2WfzHUH7g7BxIFdVMMM94OvMtjqcbFGvilAWJKFA68P0/twK2PXJKqWlUlJW
         tsBtJT75x0oQF7o2zxGHXhl22ZJi73t2lcUbTlrhwv/TpquwIUjsDgc1mmy6v5MzvibN
         +eYv4/0sB9b09fQb74i1Pt0zorSggcIEPjAqk23pSaz/XMXWyfuCMIiPWOZQ4AYnGCrv
         Dw694aRBr69tnWidDlUJPO9YJWqvgZ+wUxaEeFEQVOqGtUIQ8e8OKcZWL0uGPNbShhrt
         Frww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798200947; x=1798805747;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FjnAGuyHJ7VUyec0f/CrW5BayEiQSZZBZG3cyB3IBG8=;
        b=TlIpZV9qrmVW7TF+3r0N12eu+gm9kFKacHxqAm8ERGR7+nvbdzAWtGsg9A1Hf3dfg3
         3jeyXQpDbpw0Ftrqj5Eh0YswWZ9vh//GExgQqUeOxs9+quIqprLBur4wAtexQI3ctDFr
         kk9cWqpZhlf5W/N9qNBEmzDgq/gTb8rFaE4G/mY6DkJuzT4jEonbjmaYZ6xXToDcB+0y
         +CfxlLXk/K8Qtad0nDnIlJYpg/n/Uj5eVHTAa5Nrst31K8j/Xoc6GoIv/sRvN3nTmWPP
         i/sSoNQYRN5Gxzxi2qecu2vIxflgXot2wOzCcLm8QEVdIID+Ftx/+FkeQPkc6AoL+eJu
         pCfQ==
X-Gm-Message-State: AB4q+uHtMvag/c5KAW5oxHEMKhQcwtFgY8IGQFXkzVsqEfd7gmVWfIiG
	t7PSZ34aIdidk0KMxkUgFFT64NwqEsGEElz8W5iLXx8Nsw2awJ74Aw3FYZxmAaC+
X-Gm-Gg: AZFdTZefD1rGAoRopIc0evaOgu71CcAm/TjWPSfr68DFl4QyhdRXcmWk7IS8kB3pxPO
	CUrG+uSfJxyGQsf8OFTAD8rmeoIAgKFzs3mgqd1rTkCOskwWhYwExqdTcKkB0HWZ2y6LpIQbfNL
	4sbR8hC8rgTLoTQOhSvry4h8plDIlD320HGtrippH/IFARCntPm5N0JIYrRd52DEqPjqTHpKAZn
	qAesIDQqwGgDSIg1zK9gwW63VHVuyRknUqM40S6p6Q89cEZSo9P6btiPT3u2PI9GPmNBUOW646m
	uKeS48WfTEhY73ip/89lLAuSOq8D+HM29nmB1+AErU7DX2ryrO7FyWqkAuOAAJb2CcEJkdTgTmp
	URWrjkGmT0vCwEyJbvGqfBi/2c92+y0fYn3Gp6Wrh704xrPX61UhyUvF7HkzzbTg2fxEJb6XnJ+
	+TpMMuZ+nkVvPkYJmtcF+UocZsqhpXCYyAIOiab6KSClkb7SCsxDr9KcM3o6V6qSkhnKSvWkTNe
	T+YIG5JEcDk1t2LRgVvlC9kanieueZ0SeTqIbp3zcKhFloX93+Oh25humJXBp41HFg7MyIpdiCR
	uQg9r8b4JCC25IcM2bzB09779lEGkQiKFlpC/SO+4XMupl/A7+vIU1sJasqVniER3lg0jPee6Ps
	=
X-Received: by 2002:a05:6000:1447:b0:4f1:3e58:85d0 with SMTP id ffacd0b85a97d-4f13e58897amr16787659f8f.3.1798200946750;
        Fri, 25 Dec 2026 04:15:46 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3a3:5600:2d9e:cf0d:4543:2d54])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm38907580f8f.58.2026.12.25.04.15.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 04:15:46 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v3 2/7] Bluetooth: hci_sync: Repeat a pause with an unknown result
Date: Fri, 25 Dec 2026 13:15:28 +0100
Message-ID: <20261225121533.2049115-3-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225121533.2049115-1-rolandschober1968@gmail.com>
References: <20261225121533.2049115-1-rolandschober1968@gmail.com>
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

A pause of the advertising disables all advertising sets. If that
command is cancelled, which the abort of a CIS does to whichever command
is pending, or if it times out, the controller may have run it all the
same. The pause has failed then: the instances still count as enabled
and the advertising as not paused, so nothing enables the sets again,
and they stay silent without an error.

Seen with an HCI emulator which runs the disable of a Start Discovery
while it is cancelled, or does not answer it.

Repeat the disable if its result is unknown. It has no effect on
advertising which is disabled already (Core specification, Vol 4, Part
E, 7.8.9 and 7.8.56). To enable the sets again instead would not do: the
SoftDevice Controller of Nordic refuses this for a set which is still
enabled.

The timeout of a command may also abort the next one, which is sent
when the timer of the first one expires, so repeat it up to twice.

Fixes: ad383c2c65a5 ("Bluetooth: hci_sync: Enable advertising when LL privacy is enabled")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 net/bluetooth/hci_sync.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 8aa59e8a0338..235d95165d04 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -2143,6 +2143,13 @@ int hci_start_per_adv_sync(struct hci_dev *hdev, u8 instance, u8 sid,
 	return err;
 }
 
+/* A command which was cancelled or has timed out may still be run */
+static bool hci_cmd_result_unknown(int err)
+{
+	return err == -ECANCELED || err == -EHOSTDOWN || err == -ETIMEDOUT ||
+	       err == -EINTR;
+}
+
 static int hci_start_adv_sync(struct hci_dev *hdev, u8 instance)
 {
 	int err;
@@ -3011,6 +3018,7 @@ static int hci_le_add_accept_list_sync(struct hci_dev *hdev,
 /* This function disables/pause all advertising instances */
 static int hci_pause_advertising_sync(struct hci_dev *hdev)
 {
+	int retries = 2;
 	int err;
 	int old_state;
 
@@ -3041,8 +3049,15 @@ static int hci_pause_advertising_sync(struct hci_dev *hdev)
 
 	/* Call to disable any advertisements active on the controller.
 	 * This will succeed even if no advertisements are configured.
-	 */
-	err = hci_disable_advertising_sync(hdev);
+	 *
+	 * If the command was cancelled or has timed out, the controller may
+	 * have disabled them all the same, and nothing would enable them
+	 * again. Repeated, it has no effect on what is disabled already. The
+	 * timeout of a command may abort the next one too, so repeat it twice.
+	 */
+	do {
+		err = hci_disable_advertising_sync(hdev);
+	} while (hci_cmd_result_unknown(err) && retries--);
 	if (err)
 		return err;
 
-- 
2.47.3

