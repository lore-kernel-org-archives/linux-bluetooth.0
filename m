Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652834;
	b=kdsFYPmPdut85lP8tmq5fqtjsEoXkoOwTURNle9TJ8KNLy0zCjUCtMGXhqjl8a4GEYIy
	 cDIdXaQz/RHTKI63me2Y8kcC9+Q5OE/roFKC7ZaIbgibxmYD3WX0fCAwCE91tTxgEqjbH
	 uL7CJ8CV2KiB9m1xs8kp+Evv/KXPtyzQW2Q4s1piaScHoJvI3bfAe0botJm4McWiSzwAE
	 Cb7rIMUmgKLttvrxkNnFpO4MDMucYURF2N3iyHM8Jj33MhjBGz6rMHP+vzes+OteI7hbK
	 D0KVbC44beGUCScj1Fft0yg9dq3QxWeV7yXwl7MAv6AzwEiPhiA+RwKnQNCaKAKtr0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FPk4a7ADfNTKGhXDMS3QTZFyib24sZQxB3/hg3oVjN8=;
	b=4V3CpUQSVKDTkOcRjnbFg2Ot0o0Vs9FCAgWAw0hz0pjxIkD8KjtXCdpbTb6suYNLV03r
	 cAuVUNohrBe2NSZi+v1WpQodK9qBVHz/4FA/HLZVZ9kLEJW8NV0V6g9ACMzf8d5ueQe6u
	 H+dK+xJ9UZRGAHu/CO0yMeMDPUojujDHH1YJynANnSingYXUuZZ51J37f0lDuZYHEUU7X
	 HAtHS540RN02hrKn26UCKE7EiGQ786xMhGhhHpSoH0gbev1/oWXaJ4YyvrcXxF3OSyJMO
	 PzucUYWeRZWgwlZxEp3jr/553XoYpV07+VWW4FR7t4nrkcCM2wuJcrauJTk+LC7Wi2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LFZ7mFuI;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D3A0606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 14:13:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D3A0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LFZ7mFuI
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb995ade6cso2525915e9.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 06:13:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796652832; x=1797257632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FPk4a7ADfNTKGhXDMS3QTZFyib24sZQxB3/hg3oVjN8=;
        b=LFZ7mFuI2zclakJljixwj/RNn4q41IYhbnVIum09+HlSk4gwnTv0mNI8cWnZ58bwku
         kypLtbX4VXn4oLSOYiurgE+AzcU1UkOYgaVfHfXRWsH6IDhpDTRmC1Pmq2nDKL5HxS+t
         tz302TqZAhyNTeK3BTuVa7UtbbaHVcF8xKIa7023N2trtwyJpGxHtYQj5+GvvNoes47j
         yy2VRN5P4AjtJNVe3h/JP29XSiXLDUOymJfJXKeWx1ky8868XLJ9PbXQUmioAxHTwpcz
         AU3kntZZhlV4xQcck3hY4tkoPVAjsMoVuvLp50F2N4TeXuGSJkxtWhx2YuS62kSpGenA
         J5iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652832; x=1797257632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FPk4a7ADfNTKGhXDMS3QTZFyib24sZQxB3/hg3oVjN8=;
        b=QPh5grrN/+4kvB4xGAJv66VdchsHd36I5Uwe8yIBtWBlmD0mfWq0yKt6J/4LCUO3ac
         qbSxMfXpyJLBXvo8oAp7RMiBcN9dwC0C6MtqgIePE51xPoPsFFc+ePM9k7bC3i10folJ
         Mg+8OeVUku8ORxOuKaeDXPNADMn9+IekvgKAumVwLuDfJqpoFMl3KC1lVK/CB7CF6GNI
         ppPzPX/gyz242Bg8cX9TCqzqAuyT0XgNjGvMxUKSO0BJ4GCQ1i0c4CX3YQm3YFhSs0cI
         vOSv8P0C1Yl1XT3oABH6j5/BTxR2KHlc61Hu4qOqMLQImJrUt+YLjpkosZWJ/VcIhp5s
         j1aA==
X-Gm-Message-State: APuU4Z9jWYXEJZHFpS4SMPqNcuqxb/baSeVDosYdbGX3hF8YQfOWYy4K
	zhhSirN7hguqK9bcaRLhXaB7DKPsHJiZVNdUDrB6AFcIqDcfRD4HzZlBUrhFdu+I
X-Gm-Gg: AZFdTZcUhYHr4Rn+psXsj8IgWuridxdObwgF8j6BIwwRi20r4DXCCv7iFr0ouFI+EVw
	mVTFB91bkh/fo8wPA894ZusFMXA+0s4oRhus57NzXwpB62k1/toFqcVsb6jx3Wme+OzCokNZcet
	GRG8CRisLIRJ5DFdRz2qwfk/gRdaXAAwTCgzCcifoWbf/O54oHBiDuu95J3vybrQlRqihgG5zGQ
	tzzsm1r6O+VPhjsVPkWfv/lValQWpPGPgXWx7e4gmKppV4uyoY4/e8Hj2Em8DNEu5V2tkUID7Do
	GtPZwhxbcGcGfgJHPlYOirVvOFLfBU/fya2rvinWNC1NKUWYnMXsdtM5jP6uilbyrLDmSbLGPFt
	A1QJBFPWi0beam1oQVVXn5bYzX10DYkNS29CnP3xGHW3Y0AQiZhv9iJ1M7R9IGc9byFkSaHbsAa
	oHEar5dNP81fvWypR570AoBItV2zBn/VgQK1uWkXqHL/4Y6gFxVpQcZldAYQzWt6+Ws9y2INAWD
	5CtvDPka3ixzuJ9JL/E9QBgCDlSXng65LJfi9I47V/ejgM74byb9tCcikkyIxUTrLkdy4iKkSd2
	WH6yzq1FqV7W2NX88NLtgvVXDhyYInl+k405frTrMoLKZr1bmNykfZ4c7MlX1jeuHmK35pHy
X-Received: by 2002:a7b:c356:0:b0:4bb:7ad8:99f2 with SMTP id 5b1f17b1804b1-4bbf101f248mr107463975e9.0.1796652832522;
        Mon, 07 Dec 2026 06:13:52 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3a9:da00:24e5:3777:bcfb:6457])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a2e7sm299174495e9.2.2026.12.07.06.13.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:13:52 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: luiz.dentz@gmail.com,
	Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v4 08/12] emulator/btdev: Check the length of PA commands
Date: Mon,  7 Dec 2026 15:13:27 +0100
Message-ID: <20261207141331.389383-9-rolandschober1968@gmail.com>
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

