Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796336163;
	b=mGr9Ieb/v7hiZaWMKecsN2Jivn/0saJZ4WD/c/1OPKHhVuHcvhSGfyIfmbI8LrJVWlsh
	 dbMcFxvUCQ/WhzuRec6eCw/AEkDL0N8UN/Z8cfj7WsqSB4QngStLw9w9TBycXkYzwIygb
	 4Nmzm0pueDJzZImr/WlPnwTNm5l2QcI+nrdZyiGJUKh06uXGqMg89GRvvuKorXBUjuuS5
	 CEwOd6vlrcmci8upeJKZaS8dOloXUlvsKKq84gB3OnyfF8KevGeZHYe8cQR1y1UBlpawJ
	 CLMLuQVP4OoEtPH2y1ByYs9iGTQyP4XCfAz2t+AhHhU9r8ZfRYHYPCvkSPIsyz55u9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FPk4a7ADfNTKGhXDMS3QTZFyib24sZQxB3/hg3oVjN8=;
	b=vA0Nbp98Cgnqla+TsqE60u+aM2jtdeoJEAhm+uB5sEjPdIaKiacg7xS9dHaQFcyJDlTH
	 GxzGzRZbOt6ZALAKS2QQUDOZfVVheR0zCartFVYka6Sahu5GzbC5Cr2J8xjFDtj6NWw2Q
	 Bpd+BrjhWoh5j7LRJcKsc33skdBKZfcl0lpHw7nz+uPL5o2NOuff3m1djmlGRA7VHRy6D
	 o+rK9IMcWo+B1znHNVL7GOHlMbDwG97GUDAkaR3sl/tDH5p/E58vL6ubKnHgKap1VotV9
	 GYgNW8J0TRXFfuz/szClJahLnGw+oSt5wrwoBk3uy43PlzlpC8jqUeC/m0oSW4q7UCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cym5VS8c;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B773D606A32C
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 22:16:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B773D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cym5VS8c
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-490b7266f7bso37717f8f.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 14:16:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796336161; x=1796940961; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FPk4a7ADfNTKGhXDMS3QTZFyib24sZQxB3/hg3oVjN8=;
        b=cym5VS8cPEid0+ZK7F3WEJuIAa1l+aRWp2XAmifThfEvVq1qFvsZ2grVrlhaVU0l9H
         N9Ss76VkIaK2guJAzq6W8Jmafi2OmU7dtZp267EVWDfAdnHGHrQyjormUAmGmT/szsla
         68LmyVVb/3wW/CU2bju/SNIsalYfzpMogjTQCS8p/8MjLwqmbg1GnAkHfMzFzoZGEZ/G
         9ss5x60soRRRVVWzezfz3hA0yVrBihyrHv8tOXcXtV9STPdDhdOdroY7tfuQiu0PQpqh
         kxpkjb4PCzzIJDEL8+YJV0gBEFxjL6LO6bJOLiatkMDZzki7r5Gkb43/nzxbTI+buc4P
         sGUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796336161; x=1796940961;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FPk4a7ADfNTKGhXDMS3QTZFyib24sZQxB3/hg3oVjN8=;
        b=GD+4S8HrKbEdFfU/kKHfgtsGFy8PigMk5aurckED9ZWvhFdIP2nFpCHsDb9UHPFsVa
         3gbLHh8Ghm8KJU0oiTWIti6KUIhRqhKD3piVW/aBWDZuZdXNF8Noqt5Wr3drYY6MebGV
         qNt2tBTqfTRsM0sMpYapzypVmy3C0gGjfM962Dk89+MNoj0Pzrh4/CWJi+9v8SD5K4xE
         QMpcmqjUEO3MBZVadzA/gOuczLTB0QrlNKykOEETt4MTcQyUR+XSU3PZOPPpYe2yGgps
         tTI8sGsA/KImAOt5id09EnDtGipO8wT4vEsMVSmcabZNFdo4FaHLPANcN51bjXa2ti58
         xMUw==
X-Gm-Message-State: APuU4Z+YpzxYL6z50a61T33cw25U+VTlEA9dtcwUXmwLl5Jpj31MdJDm
	4HHI/ga9FfDWdHp4K0Gxd6m9yBa8ZMWgSKD2Afx+57oXBq4ZLCupPdUgNH/835S+
X-Gm-Gg: AZFdTZfBz2zGud+vMhJyG8wGb/iZ1RuCUAwILmqAYwN9zXRo/j1QmjlzpmIlrnI8qWv
	aXjhSQK7WU0UAnp+RCckuVB0k1GopILn8leIM5jRIbz95TsE26Q4iKNu0f6KYva41DRQy4xhkbG
	UW834P5LdRzVQr8d2hEYu+TJeMdArxwxef1ZJQ1opExhMXbegf2DFYd8ktPhO4i8ZZuxGg3ooyW
	Y5XEFCoZZvhwCnCp8Htyg7FSANmuaJvYbXXWI3nGkGn4B7gwAZz70ZrmBJIT30V+QYLGvG984xY
	WVXQE+JpxMDtjrFi3FVqpVLkRnaTqtGD/tr9E0rb51Urnlp7ckvmY7az2ny0cJixV3NVreZ++2l
	oEG5RiC8ovAatohPa7gohZfsrss2mYIEjT5ETAQnv2mNPB+unrRc6Uar9pv7XnnJtmq+CAcYZqX
	1xR3lpdX95ghL9RruDdfd8g3cVcsHsPdX5f8V7lBJWOC/UEA/wftwZlbWB6jj3nLXVL3aXBcrBv
	oEj+g1LLicgw7m8f66u1IKAlOIz+hAvrBTL1QsOdM1BkD/IrPn5wSjE+6RQ8G5yusKW9KPbUDqY
	sk5zhVTKb95gRaN2bcdaMkIz0gco4rQG+WjMHzdjWi3CSLdh
X-Received: by 2002:a05:600c:1111:b0:4bb:b884:7ec6 with SMTP id 5b1f17b1804b1-4bbeb5ffc2amr731695e9.0.1796336160918;
        Thu, 03 Dec 2026 14:16:00 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b39a:7900:a13b:fe74:8c9c:c788])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e11fsm1584273f8f.51.2026.12.03.14.16.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:16:00 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: luiz.dentz@gmail.com,
	Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v3 08/12] emulator/btdev: Check the length of PA commands
Date: Thu,  3 Dec 2026 23:15:28 +0100
Message-ID: <20261203221532.682750-9-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203221532.682750-1-rolandschober1968@gmail.com>
References: <20261203221532.682750-1-rolandschober1968@gmail.com>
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

