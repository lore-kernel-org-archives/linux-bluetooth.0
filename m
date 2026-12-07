Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652835;
	b=hRlTCXq3ZtUqjd+/CfCx207s/yHlslJ+tGg6LG5GuCproph1oKWOggvxm+3x+ryIzxE6
	 QVMK5sG5RUnMK7D8AE9Fv8a5Y/XjTC4xdrD/1eWsNN/0G/KKEL+960O9SYbzhMGn+mDVk
	 HKkr6GTfy+6rosNtZSRBnJ17W0xAq9+GRjc2UXC4wmJq/9noBjx5szufn6uFyMVPDsrVT
	 k0RX2tqgneay4KDzOHzwdYNJkYEEFBhCU7ORlQtl0KI5wy0XjGPU660NbiAn2Qk0ToeFH
	 dcccXy1NZRsy8efND7iZMDVHjV20i5s1RWfU97FNfkk7eGRi3BgwRxeyi8RuPtXyf9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a6Du3nZGIwO/caC3UD53XmBftHS8TmOa6KjQIfF/jZ4=;
	b=dG22Z9+MrS2VTgXqab8Ub2Zvs95N1Wp+KLYAlO1+H98LwsF7Zw48JTmo+vsAdsp63pYc
	 yjFWrUfBEtPd7Hk8G65ZU6Kq4oDDzuCokcI+GJyywqZT3CKReqUzo2uqyylaFN7HNaOc5
	 9jhIgmxOYNxMZISMG+oHwLJ8sNPMVos6zgfH09bGXd5WnBy9cQy3Uzo8pujBCQbYXfs4c
	 4NGZdW1FiJZ4xvvda3jYzhdSvvmYRlvK8xIIZnIuiyeQW2L4iynvAtlloCp0N/OGRae8L
	 Qn6AI1sr+GDKCyX3p+zYx+Jd6ulkJwdWXx4CAXzGn/aYqLu9iOcS1ac86n+eAdLCgqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=olLLlQRd;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DB54606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 14:13:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DB54606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=olLLlQRd
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb5e3cbf45so2766375e9.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 06:13:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796652834; x=1797257634; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a6Du3nZGIwO/caC3UD53XmBftHS8TmOa6KjQIfF/jZ4=;
        b=olLLlQRd28Z21XlFGJINn8D+fxJMXF8PmUB8SMjyaOaLOLAzJIX0Ct1gaW+vX8t8Js
         DXURzX1S2CORKoN/Rgk79f055N5uJkBoJACndmkvFcmQA6bmQY7RXu7JAV7mZTUp3QR3
         QRkqSuRs+4BUtYdikeQXj1g1gCjbv71WNKQZuofmnpt2T8KsLJaObxpbtJsrV29CCLdb
         ctMPw04RHxaFiXyoZ3Tlibzb/SONXYhj53D2B8eJusuAlAtLDzeChoLtyzOBym6SRVWf
         leMyNEZqTBDlOBUSjfo5PzOhG9uucDedM4VZfmg20E+LOCCR4iGYB1Q5ddOvzW4OJiq4
         HPcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652834; x=1797257634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a6Du3nZGIwO/caC3UD53XmBftHS8TmOa6KjQIfF/jZ4=;
        b=fbBMJ/ITW98MSjT1qWB9As/9E8s2dKKk43Do6NMKet94P1hW+1tcUj9xP1lWBiiXyG
         RIkTDwWY/EHywiw+kjDxJlMZTBd5MjzkfJ8XVOtvrNKwAwfDE2Yq2OFtRnSAEL94Inju
         0N8vP3GPsMyCfFVBGuhXHGZePC3slPoqOx2BIuNP6otIHl9Ji3Mh3is9EDgSahc+m7VV
         DcGGKbz4GFLapHg/kDb4/fDPQGPxV4ZffGUDIBVNvqgR/3JuEX/maupXC/eoX0eIVg32
         GzRbXOCylYeaPnygt4ExceYXYzvEXf6YLzPEDklsr6LKb8GgnWKl10piEnrTzjuxVoX/
         r/0g==
X-Gm-Message-State: APuU4Z+rO02S03xGYRK4ymXOueCEZYly02jHOelZECxZPJ3eyF+BmOcw
	NJQtuiBPKmbmB4y7scj8krJi5EGPYKiTgG85T+5xNLfTn3S1/clM6MKpBY8OOWBw
X-Gm-Gg: AZFdTZdBJ89Zbpfb5Vm6gYiL0KitktQeHXISHINZ/frhhfOkq6kMRrfqLn932v/eUam
	iaUuGvx7rn6lxH3aRQFmazS8KpuF6/5uPeex1OYoRb1gCFtnQ2nfnu6kpWd0Ut4f3dV3x5BUluE
	HRQsxVeSsYEdjpV6qBtt/77d5AJrg5MrbqQYPsSbX1dblnGn9IsA0Z5rfU2cxwCVbi0pmQ9u8k+
	YRF1WcFyyr9gc/Qa/GaFKEoutL/N8aSE3TyJtCw0mp/Wb0lRp8Wl0hotZupJWp73wg4OHfRc7Qi
	j3HyjgCABy/TXxxS54xJq9iPhVXyWR/k9AALCCEbT2vfPGv/Pn+5zEGYtN6O5BY9PBqOo0/NaKT
	RTq8uva0se2QCFifzv/6/XuOO9xMFX22EDHwhnd7VmUSzZxQ02oJGePRzrELTRTQaIe0yrjjHLT
	OZeMDUgM0MtpExIMNfNW6H9GW94aFADJS21oYAjoSfOvC275JXI01q/Nt/CK+rxd7yGLeoPsLxI
	CM2DpI3lp4+NKa/I7zUP58I9tAaMZSTk1OjetEEnRJTDqJei2s54xoG5X6MX2HfiNnjiQos5GYj
	jYFBXKv1MPB8Re4gEb6YCA/l6JvHiPkW+kZkhsQvo3WOb3KH3fQ=
X-Received: by 2002:a7b:c356:0:b0:4bb:7ad8:99f2 with SMTP id 5b1f17b1804b1-4bbf101f248mr107465025e9.0.1796652833669;
        Mon, 07 Dec 2026 06:13:53 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3a9:da00:24e5:3777:bcfb:6457])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a2e7sm299174495e9.2.2026.12.07.06.13.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:13:53 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: luiz.dentz@gmail.com,
	Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v4 10/12] emulator/btdev: Keep advertising sets with PA enabled
Date: Mon,  7 Dec 2026 15:13:29 +0100
Message-ID: <20261207141331.389383-11-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207141331.389383-1-rolandschober1968@gmail.com>
References: <20261207141331.389383-1-rolandschober1968@gmail.com>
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

LE Remove Advertising Set and LE Clear Advertising Sets are answered
with Command Disallowed while periodic advertising is enabled on the
set, as the specification says.

The set is the one named in LE Set Periodic Advertising Parameters.
LE Set Periodic Advertising Enable took any handle so far: it is now
answered with Unknown Advertising Identifier for a set which does not
exist, and with Command Disallowed for a set other than the one with
the parameters.

Assisted-by: Claude:claude-fable-5-2
---
 emulator/btdev.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/emulator/btdev.c b/emulator/btdev.c
index fc5cfb1ba..5ea22acbf 100644
--- a/emulator/btdev.c
+++ b/emulator/btdev.c
@@ -268,6 +268,7 @@ struct btdev {
 	uint16_t le_pa_max_interval;
 	uint8_t  le_pa_data_len;
 	uint8_t  le_pa_data[MAX_PA_DATA_LEN];
+	uint8_t  le_pa_handle;
 	uint8_t  le_ltk[16];
 	uint8_t  hdt_def_mic_len;
 	uint8_t  hdt_def_format;
@@ -5990,7 +5991,8 @@ static int cmd_remove_adv_set(struct btdev *dev, const void *data,
 		return 0;
 	}
 
-	if (ext_adv->enable) {
+	if (ext_adv->enable || (dev->le_pa_enable &&
+				dev->le_pa_handle == cmd->handle)) {
 		status = BT_HCI_ERR_COMMAND_DISALLOWED;
 		cmd_complete(dev, BT_HCI_CMD_LE_REMOVE_ADV_SET, &status,
 						sizeof(status));
@@ -6012,6 +6014,13 @@ static int cmd_clear_adv_sets(struct btdev *dev, const void *data,
 	const struct queue_entry *entry;
 	uint8_t status = BT_HCI_ERR_SUCCESS;
 
+	if (dev->le_pa_enable) {
+		status = BT_HCI_ERR_COMMAND_DISALLOWED;
+		cmd_complete(dev, BT_HCI_CMD_LE_CLEAR_ADV_SETS, &status,
+							sizeof(status));
+		return 0;
+	}
+
 	for (entry = queue_get_entries(dev->le_ext_adv); entry;
 							entry = entry->next) {
 		struct le_ext_adv *ext_adv = entry->data;
@@ -6048,6 +6057,7 @@ static int cmd_set_pa_params(struct btdev *dev, const void *data,
 		dev->le_pa_properties = le16_to_cpu(cmd->properties);
 		dev->le_pa_min_interval = cmd->min_interval;
 		dev->le_pa_max_interval = cmd->max_interval;
+		dev->le_pa_handle = cmd->handle;
 	}
 
 	cmd_complete(dev, BT_HCI_CMD_LE_SET_PA_PARAMS, &status,
@@ -6282,7 +6292,12 @@ static int cmd_set_pa_enable(struct btdev *dev, const void *data, uint8_t len)
 	if (len != sizeof(*cmd))
 		return -EINVAL;
 
-	if (dev->le_pa_enable == cmd->enable) {
+	if (!queue_find(dev->le_ext_adv, match_ext_adv_handle,
+					UINT_TO_PTR(cmd->handle))) {
+		status = BT_HCI_ERR_UNKNOWN_ADVERTISING_ID;
+	} else if (cmd->handle != dev->le_pa_handle ||
+					dev->le_pa_enable == cmd->enable) {
+		/* There is one train, on the set which has the parameters */
 		status = BT_HCI_ERR_COMMAND_DISALLOWED;
 	} else {
 		dev->le_pa_enable = cmd->enable;
-- 
2.47.3

