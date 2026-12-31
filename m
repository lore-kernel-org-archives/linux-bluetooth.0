Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713533;
	b=3s/zb7bxmswAG04wQfMKjeJsGOz9njl25m1SH3L8K0ms9JxDfsAiF0t+rR9SpyluNNIT
	 +qF2tLEa5Q/mjE0gMtC8ZcLT+hHDoFTt2FiUP/O444/Cis620U3j+rMGTgW1UuQbG4z0k
	 s8Sro/k/Fj+R8NUqsJL5X+r9kaWyCPAo6T9cz0tnZ7EmlJM+rM9QBxPVlpF0ftELvrVrd
	 4glRaQLKye8Iu7gVMBWn03sxizjO6mTdj2IIE3aFi6Dk5FwGqTziVT+i4IDyCcMuRzWxI
	 U2s6c+vVE4KiA3IUqulP7klMERC3OnPJnryuq+NSug9YhtgnV647DK27MDpO2YhD/AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vT+2y8tpp9MsVr2wetMRqhRdymO5+4EYhqJgnP2KVe8=;
	b=BzDamyDb+fpy0JcBRiJNIICxFKf2r7Q3vlgi1PvRnhK7Gu3gRBN6NzGhkh1TLynLv+XT
	 Sj3wwJSj+ZP4JrPI+1yTjKNlqptvKGdBIW6tzjyBbUzcgQ+XZcTbB0Om9GkXGAv6dcjzN
	 J/ePdK4/Kx6tmF8BjgHMVn8GNUf3avwbFEteVyU8jYn0h/ncsg39tTPD0wZurkWT79JFM
	 sN7xU8FmNZTqhsbfnkYJ1YnV9besH5xzAcELe03dm9xLsn6k50CHX7FDlypnMKRuwXwIN
	 KEaabPEuznlTXFOW4XVxrM6lXUm+pTv+d1shIhP39BVkL8lRSBz5eZWw7/IoBP955bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k4ULYz3q;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8937A606A688
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 10:38:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8937A606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k4ULYz3q
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bf40abf0dbso2306855e9.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 02:38:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798713532; x=1799318332; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vT+2y8tpp9MsVr2wetMRqhRdymO5+4EYhqJgnP2KVe8=;
        b=k4ULYz3qXW/KcLMImWkeTcddalCy/67MZ0TUdJYnKWoqfg0+DsA5ikkKvjJHJnoo1b
         OCPY9096gueeCFVUCCrBgKyNhRFk4DPUtGjGfnBi5DZk2vEPgg1MMj9I5GhMiCl/iRYV
         WPGL9JodSmAhL4m0uvY8wwJ+zg8tOZ71ry/kRsI/4mAD/AGQqCGYGeEv8DXCZcDFtE5P
         953qfRqXRpRJy7Q3jAl5V/ZmFou5FnM0fl6maOmaeHm+9Gp7ijqnX8MPEoWZzxRGZIE1
         B03OwatrKmCxkW+om9V0zhxJeooTrnKVbr2qyj7GhEtF3ptQYWJidEgBxlqroDWm6dB/
         YpBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713532; x=1799318332;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vT+2y8tpp9MsVr2wetMRqhRdymO5+4EYhqJgnP2KVe8=;
        b=vhr8hBTnwZw1dDAuy5ugEAI3LWxawVsrLEQdEtO2WaPa88vNeiAj/gQKc4IdK05vey
         4D6fn7k0ZM826KXJNftrrM8/3Ja7uZInKVOZZIOnQKTzi9qPuMLTF1uk6XAJn8d8sxeM
         ow48o0Ma7ky37mjlVy911nwTt2NMrZzA37cO9n0g+PF4MMw6H+6LvpbwU3Ou+IZRDfLM
         1EAqc8RaEJJI8R7os3vjrvhqcOmK1JfjAYf9C/+7S3hlRnqjCJFV9Oi8QbLv7CFCp144
         wUIYRsh7UGnfojgHLGt93AuX8eUfR+P7Cle1/h0dv5XpbQI5v6Il69YltpDXPTfYt23z
         HSzg==
X-Gm-Message-State: AB4q+uEZG4yx7qXbK3cvHcXYdbRY+DHkFdBkB994cHyyPvS7B1n7qcRJ
	t+yxZtrlCNUKsxfv5iiB6UmASHY3b+yQkMtT7AIG1kyD3bOXAMAk6EDAIElT+DkN
X-Gm-Gg: AZFdTZeIzqu10dMSO2mbJsaczz1vJJ6q97CUxyQ0JdLWOgBladOExT7nZ6W2dc0nc3G
	8opmDakDtk7jZO2ea3vuXhNK1z0G6igtkp6xt5EqhBrkTr+QBtuAdjeSR5kag7XCMG4N5NcgFwp
	vFep62eE0R9fHCDBNWNyaQPKMGVh6GvHjDqTVl+zU4vcpX71u7zayXLbXlyoeZXallymrlFXvfP
	sHBTFhxS9wPmpmTXy1OzpHQHLaG3iGV4lNfkAEU3Uwk9GugaQzQDuKIBgIhiLI6aSokz9QqR8Zl
	43amhRjZHtFYcJjQtTxa6DT+OFI0w7L2hVA5KPyoSlqxDS6uXHYKY8latY+WyPK2efInbldx6Xg
	YpkjUVlqhtuAwMMQeAvHxkiir1oDHVisJeeTzkOWnude3wewNA4WY5PoMM1+P/YvqtnRAc3nNLB
	tTFxG7ZMGQE+fi5dZFJ1nxSEpZtjmH8VjXBSE5RZOW6bXkZjA9TcWKvjL1op5Q+n9t13vBj+Lyb
	dAOxqS5bm8Iht8LlHcgdfPZxgCEidoKjtIBqUqJEgXq9+KKf6gT4fwEc3qct1U148qF2W9bSZ7x
	Cng2bfmW56oRhqUNR9LuqfxU0HD8shAtZJftSdtNSURy1DGR0VDzuEOXAFfPYLqoykxo8PDVZ16
	Q42MB0L8OV4unRFyDFDSA
X-Received: by 2002:a05:600c:215a:b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bdcf8934bfmr333715615e9.1.1798713531964;
        Thu, 31 Dec 2026 02:38:51 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b38e:bf00:260d:f00f:b858:8c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm401134555e9.1.2026.12.31.02.38.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:38:51 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v2 02/10] emulator/btdev: Check the length of PA commands
Date: Thu, 31 Dec 2026 11:38:31 +0100
Message-ID: <20261231103839.1924720-3-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261231103839.1924720-1-rolandschober1968@gmail.com>
References: <20261231103839.1924720-1-rolandschober1968@gmail.com>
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
index b9f126c58..a19df7d1c 100644
--- a/emulator/btdev.c
+++ b/emulator/btdev.c
@@ -6010,6 +6010,9 @@ static int cmd_remove_adv_set(struct btdev *dev, const void *data,
 	struct le_ext_adv *ext_adv;
 	uint8_t status = BT_HCI_ERR_SUCCESS;
 
+	if (len != sizeof(*cmd))
+		return -EINVAL;
+
 	ext_adv = queue_find(dev->le_ext_adv, match_ext_adv_handle,
 						UINT_TO_PTR(cmd->handle));
 	if (!ext_adv) {
@@ -6067,6 +6070,9 @@ static int cmd_set_pa_params(struct btdev *dev, const void *data,
 	const struct bt_hci_cmd_le_set_pa_params *cmd = data;
 	uint8_t status;
 
+	if (len != sizeof(*cmd))
+		return -EINVAL;
+
 	if (dev->le_pa_enable) {
 		status = BT_HCI_ERR_COMMAND_DISALLOWED;
 	} else {
@@ -6086,7 +6092,12 @@ static int cmd_set_pa_data(struct btdev *dev, const void *data,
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
@@ -6300,6 +6311,9 @@ static int cmd_set_pa_enable(struct btdev *dev, const void *data, uint8_t len)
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

