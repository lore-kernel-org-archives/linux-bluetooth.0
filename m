Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735681;
	b=U9n2iWu0bSc8bT/xR+XHEys9pv8wEWRBBuOXNXkbr7Gd2AYvD/bdssxDyIdsHCKE7l4S
	 VTjrLd73RfZlcLbiKPlnQkIbOIM7i0csMA1LGZ0nerE/FFUCVbVhTLsfkEQCZ1/Am8dw8
	 TBmZ6X65lODtKSqnvnH7V+2nTFodpu5kvizKBfg9p3A29binIc8NgsiTLFPuo1xbzJbdZ
	 Nn4fdHArwNZyn2nzzpf1K9EojVCvBvCaC4Sc1RmpBu+RidL7Mo6L3YFEQLR39zgN4W4Mn
	 0seYId2DajS1+tojeItOLkHkhqa6H969Q3Q0e5pNMhEMmJmY1aCcWgwE9ap+D8bzkUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FPk4a7ADfNTKGhXDMS3QTZFyib24sZQxB3/hg3oVjN8=;
	b=iDNRyfum/XBGYFfrzuGk4zMQhfskFswWBHzedxLBQH0JcAgKicFBdenojQQ0YCno/f5r
	 VNglAYu6gjuGyLLrln9ySqCFxhP75dBxcCkcJGvkGwSXm3WPzTQVPtGZqtsImPe1a1umr
	 u61EA8R87UnDXy7MiljJLuHJ24SlXZRRJ5NnSeJtlgQZXGj0MSFAcy3Y0Lt3bR57tB+V0
	 QWT+mC9BwB5tNMqkjemWHLcyyat7R90OkXDAAN7CK6sqCR+AzJshss+CPu+5v2XSGw9bJ
	 kh7PFbJ9ln42jDlsDnJlrmRT+aq0ml3V4NGhB3179G5wZg0wHXUMmn/Dp3rKfBOH7gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LtlJreB/";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0308C606A33B
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 13:14:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0308C606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LtlJreB/
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4af52002471so2686935e9.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 05:14:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796735679; x=1797340479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FPk4a7ADfNTKGhXDMS3QTZFyib24sZQxB3/hg3oVjN8=;
        b=LtlJreB/IYW4cfJWH9pq/5ojmqgadffTnmHDBZXpn5Dj5HmBz3ZT8SpxCq8wn4q+G8
         o1vKRd/bWe7uXZVVvl66g3hxu/jT8Q99c1DFwa1BBzVZZqgxT2t36UBLHII2rIuGL3WQ
         sre3KhxweaYCoLNO7l/d6FPkGvzWfiDMjnTU++sUm1lLrQ54jwsfAxNL5ntIuUTUi2LP
         2AI3wAUkb1mm33NbjyaWA1AXHOdeYQc1aauy9+3ekGoQKe33fCH21DivdW4hQMFlO6E2
         43qeFqwaKwae4EMqOtPpJM/5n6d0tiUhE/SYJkOIK84u0jrElKPtuM9hahuNqGQLU2Tv
         wEfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735679; x=1797340479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FPk4a7ADfNTKGhXDMS3QTZFyib24sZQxB3/hg3oVjN8=;
        b=xy2VrBNqMP1KD8sck0/ibzrLmRqHqMQCW80gdDxDgy96tCQ9Hn0o9U5XuA6rBywlxY
         vw0u1cng630lY9S6zu1Vw5mS4hCrBCnFKeAHkwNHSCFjcN3S1mVmWKdFds/mQCdqqT3h
         /zDDM2VQ9DypcIubBGmVQsnyLLj590IY9SvUE/xdNANM+TGtc1GwbayXTFxv30BsSa8X
         m3WiKwcYruGAoPx9Sz30niAkyiJ3/C+q6lru/5dSpCV2e0YFuNh8Eirw/B+EiHizV5mQ
         fbfs88N5ssKMwXNZ5IJuaxBm9ltjJxVcg+3xAn0Ypvj0fSWCyvrq6qS1sXR6YzCiSiuM
         J1AA==
X-Gm-Message-State: APuU4Z/nVVO3C0yy/2VnMX0M3+KrsguROq1Z0uDvIVQtNw4e0KoABKkr
	ApEWgzm4pY0oQltsk+vken38s8ldhCHJprBiyp/s2wrWciwWCP5zc/zZ5ATrDdG4
X-Gm-Gg: AZFdTZeg7ajFRxRA0sH3Z/aK7+pQ1jeXT8eAznj5XfFcDWLp75+TLy5FWpm/p9INIIt
	HXhawlhXXCR9/dqOgkMHDGWFrDbQMDU4paN6K5kr87rcmPx5k1X8quHvZF3Bkf+e7kBzPgf8eTQ
	bqUWBmpba1wC/s9HlXVfqk+OQcTm+OoXFlPDMDfq1bVEtSEk9yHYPKYpTtecPOud9wUzGqLD8MF
	noX/+WEeVh9i/CVik2kgazjqSOA2Qnyz0thpiFePzrlq6w2laP4ud9I5ChBZ3ylaHEN8vBM9Bkg
	+eJ1Tz1PIh/R5C5W+rd//nRxNpm2eDBLABmK5LM+xRvggXd5ixCUHTE2aODMYEyugyaFYvS0RAB
	MQf0l8gLkEOSU24V67OGmjGLXM0eEMd/UDdRS4HpIO952PX0Y3EcH8amzVAqeCHJ0yl8jWc3dVz
	a1aSUarsqsDAPKEDi1ALTbhZ2GeE/PfLa4RTi2pAVZ3YFhZ2/yfS0kDKF/JLidGgV5pWmU9sRWO
	FSFpggQIqG53Sd4qKDpvEFxbHeljFOfu0SM2JfYw4ER1zfYp43ukmezR3kSce+p5qLdKIL25AbQ
	MigPOvWE3LhkgXOAadN+OjIcA9uwSJCpSehJrR1J2DMlbQP4htdpDjaw5zRTLcYgXIw42FA=
X-Received: by 2002:a05:600c:5707:b0:4bb:b884:7ec6 with SMTP id 5b1f17b1804b1-4bbf101f084mr146834525e9.0.1796735679279;
        Tue, 08 Dec 2026 05:14:39 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3bd:7300:723c:1eeb:d8a5:a057])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07c03ab9sm89663575e9.2.2026.12.08.05.14.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:14:38 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v5 08/13] emulator/btdev: Check the length of PA commands
Date: Tue,  8 Dec 2026 14:14:16 +0100
Message-ID: <20261208131421.363040-9-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208131421.363040-1-rolandschober1968@gmail.com>
References: <20261208131421.363040-1-rolandschober1968@gmail.com>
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

btdev hands a command of any length to its handler. The handlers of
LE Set Periodic Advertising Parameters, Data and Enable and of LE
Remove Advertising Set read their parameters without a look at the
length: a command which is too short makes them read beyond the
packet, and LE Set Periodic Advertising Data copies as many octets as
its length field says, whatever the command holds.

Answer a command of the wrong length with Invalid HCI Command
Parameters. The following patches add to these handlers.

Assisted-by: Claude:claude-fable-5-2
---
 emulator/btdev.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/emulator/btdev.c b/emulator/btdev.c
index 7c6307180..3987972ac 100644
--- a/emulator/btdev.c
+++ b/emulator/btdev.c
@@ -5977,6 +5977,9 @@ static int cmd_remove_adv_set(struct btdev *dev, const void *data,
 	struct le_ext_adv *ext_adv;
 	uint8_t status = BT_HCI_ERR_SUCCESS;
 
+	if (len != sizeof(*cmd))
+		return -EINVAL;
+
 	ext_adv = queue_find(dev->le_ext_adv, match_ext_adv_handle,
 						UINT_TO_PTR(cmd->handle));
 	if (!ext_adv) {
@@ -6034,6 +6037,9 @@ static int cmd_set_pa_params(struct btdev *dev, const void *data,
 	const struct bt_hci_cmd_le_set_pa_params *cmd = data;
 	uint8_t status;
 
+	if (len != sizeof(*cmd))
+		return -EINVAL;
+
 	if (dev->le_pa_enable) {
 		status = BT_HCI_ERR_COMMAND_DISALLOWED;
 	} else {
@@ -6053,7 +6059,12 @@ static int cmd_set_pa_data(struct btdev *dev, const void *data,
 {
 	const struct bt_hci_cmd_le_set_pa_data *cmd = data;
 	uint8_t status = BT_HCI_ERR_SUCCESS;
-	uint8_t data_len = cmd->data_len;
+	uint8_t data_len;
+
+	if (len < sizeof(*cmd) || cmd->data_len != len - sizeof(*cmd))
+		return -EINVAL;
+
+	data_len = cmd->data_len;
 
 	if (data_len > MAX_PA_DATA_LEN)
 		data_len = MAX_PA_DATA_LEN;
@@ -6267,6 +6278,9 @@ static int cmd_set_pa_enable(struct btdev *dev, const void *data, uint8_t len)
 	uint8_t status;
 	int i;
 
+	if (len != sizeof(*cmd))
+		return -EINVAL;
+
 	if (dev->le_pa_enable == cmd->enable) {
 		status = BT_HCI_ERR_COMMAND_DISALLOWED;
 	} else {
-- 
2.47.3

