Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821013;
	b=4gEqQf5RK2tPk+Q+9H49ku/QkQJrr9sqVl56k2lQKonaI7z/W1//qYGmf3KI7LmlXhrR
	 3b1x3J5pEjDEOGSOBW88o+grn2wUmgTMGEwdrUYVbhzvMYdGl6qg+mNMtd7wifFTZ/U3j
	 DTPX0REgbAiQaVK2Q9NGWWY33NLtwOZ0usmPjaSfsms097wAcWQwiTFBwXf8y+LyENTQ4
	 pI6LVpCTcbBZqfo1TYZL0NvMyF7MLSsYy9cjlf61jcldWO8Wv9b0DbtgY8WFnnrloWUwO
	 mFn1gKHrK/n21B42q0BxoOUbixv9n9ZI36wKP7EuRQxE5WEn3s6vAQUYJue+TmAYakA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FPk4a7ADfNTKGhXDMS3QTZFyib24sZQxB3/hg3oVjN8=;
	b=sc0znmNI06cBKpOs8ExI9bG/pNEL1N0+FGF43Hy1CMn0s0QfIOdIc66cUR88Q7WpagJh
	 q4jvOVqBUWuk7fx/lgJKKMtNqqg+OyKev0dy45Q8btLXdfUNlkYX1xVNWTEDK58zrzMwH
	 Q0cv/wn0E1I4EOWcLcjqx5AdHuOhQE1iARqdclYCxcbwIrnSMq4gX3vd6mz3B1rGOCOVB
	 9h3hxfXB6oSUOiE0Dmoz15K5TxD0gXxFKXkmaf+RrkgE05ivmszqUbXuGQWwPpPvbt+Cx
	 5+HEox0c4jOBLofwb1nNwdOCfss7lWoC0leVZDj49KYnrXS5Uz036OHjM126hcVe6Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="a8UqDJr/";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84083606A330
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 12:56:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84083606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a8UqDJr/
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48ff6bd58b8so63382f8f.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 04:56:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796821012; x=1797425812; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FPk4a7ADfNTKGhXDMS3QTZFyib24sZQxB3/hg3oVjN8=;
        b=a8UqDJr/zaggwGNALy2jstS/uZupIg3+u++v/00Sc2tcvWVZTBO/CCHwsZc2nfYaFI
         616sDo8QX9uH7XNnTG/Phbhb1JFMXKRx9IRce6Y851e4pgJMbe1bstePfED5+gxmncce
         98Odpb2nQKjjCK8TWPoOl9MiPIONt2OZoxVJmehPrP/bZ0YKIdKZo7xTh0b4oFuuuO1c
         BVquteaeYz11ylBL9wuZxlFs9vwjWpWoenrD5v5tb8/D0hINMhgN0eFFDtm9TJXqtbUK
         Rzx5z/lmOhXfSdd/EupjpFWD48nCQYCfw0Jo+f795AXNPmeq80vIPLHV96ASV9rOmeZn
         saPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821012; x=1797425812;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FPk4a7ADfNTKGhXDMS3QTZFyib24sZQxB3/hg3oVjN8=;
        b=eqyUV5RnBlQEIRqCAvxKrysG6q+JyKnUQLDe30GNVjSofFyb/YaUIUp4Rj62cGaX29
         kDWkQmFWalHXW00C79qPmAmtPkhz0rxaTIe+pFOMzTSbTE0GhMGPcRZ7wA76K9zyRW23
         hp3TUHcurpkmvFgvuZukBHnHJoUukYM6M5JidhOt2yi0py18eKmhWGVMJfZEPotKGOAK
         3np24PIRCQvDIU0zHDSCC/aF7/kuGLpNbxv7rt5bjVXLKXRpVBj9lHktqbjMFr0VZoma
         3iXccio/fMPRLcr6awpzoiS9UzlolUzms0gNl+n1gcNtHO1BSf3cH2u70S+99v0KHc8P
         txRA==
X-Gm-Message-State: AB4q+uGZI738/sxbkRI7d6ekn+HIaC42hv3P1hZRuAEu/bOvfLB8yDCQ
	OfA2Vaw/0VHSqL7QIV4x4g52TjPQRxHBe53A7mTFpMRFKA7FvX1ErztTCXDSwSUihh0FeA==
X-Gm-Gg: AZFdTZfIdLrLRMsTqcydj8q0HUdBgdnwuZpir8q5nuV1Y4FaB++Zbx82hR+vxIodgLA
	auxT+eUTt2LdMZ8IvSMpyQOqzzaDvSXuzWFrQh77gTCTQt5EpUSnEHy6VN/zSN12kkmpOn8YH5h
	/yHIUwMK1P02MsZKf/tAysRiNehimptgooTQ5ss6+5Q6mIT1gjJ701qyVkLNeYJMSwtQbCfIljg
	AQrGSKuBjmzqc7Phof9ZDHWutBUoKHgmNVbknBzYelMFj6kVnBxI1W2JV3lAO751ABCw6tG+HNP
	pD+g5PVHTzD+juv5qeJeoSUwVDBdyDkJ3202Mdsj3ax4aaDmnRgH5UO2d665YF8QoY315vP40Py
	fDfy0BZ7EpJZzGS7YxWqOLbJnaU5FfF4+pzjUnpvxRAasi7hIN/mnRi+/hB4LSXsYWwdQQHlpNy
	yJiXrMxKhF6TQbX//4/Bc7Ve/kPBFvyeVXx4tKzqqEmacAgAN4YhVn1IwI8MwC7ib3DyoiPvEXZ
	WivSsR06uprwRf4Wurf7U7LvQzib+24NfpH300bBYf5LcnnKIkm72pkhK5JxhBAhapj1FONsnXd
	hPIy5SaX40+rsN+RqAi6/OofpgxOT03gWjZwMffEoDUzEFzwr5g/
X-Received: by 2002:a5d:5f8a:0:b0:4d3:f708:1af9 with SMTP id ffacd0b85a97d-4e0f180675cmr2042916f8f.0.1796821011904;
        Wed, 09 Dec 2026 04:56:51 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c22:9fef:ea71:3360:4de9:2d77])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm6575952f8f.54.2026.12.09.04.56.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:56:51 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v8 08/14] emulator/btdev: Check the length of PA commands
Date: Wed,  9 Dec 2026 13:56:25 +0100
Message-ID: <20261209125631.602766-9-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209125631.602766-1-rolandschober1968@gmail.com>
References: <20261209125631.602766-1-rolandschober1968@gmail.com>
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

