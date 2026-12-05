Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452589;
	b=iymSg/iGS/3TZnd1D4ug0B4uANTZ6T3KxXsy48KR56yVm2Fws4GcmEklavNHHOilVrpN
	 6VsHeGe07n/hDzBcbdWYVUdsRkj0vS8FI47nV51cIaa52B5eg/ndjzbJEy/qaSbLtW0Sw
	 SfJWE0MqHpEDeLqGuwLMcB/LqUgq8rQUam/Wf2Oj2k5JSVqWfKIUg6SGmYXWFY8+1QgK6
	 TEVd/9SaMZWcjGoEL9bEX3jzxkE0daS9TfRP4q9CfcTJm5uiNzQOoxYKjnbOHxiyPgQNa
	 QU0wwgkh3D2wJ67EPGkJmmHT/A5JhBshkk6hYQbJQSvmdSCoIobmRU0X/NWbx/HyjOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aUk6LzucK0wpEz1HMEJA9gXbc7lPOhUu7QsTnZ1QmBs=;
	b=H/gZDV6rvagQ05wdEkJ3DeI6M9tyOYhq/kXLHxCD5KvhN+GMYDEA/pwj44AkHyxtUWkc
	 XdOKz41qLnz16kxY8Ty8A2Z5lnYMQkmKLyEs6QZpTC+mRMarVJz7ElzpkI8JYeI0HCHHt
	 v3MTNvgWDhh/5oPNhyCNNHtajzwtoIHBvrI3XJTHzemKdOj5FZGHxIM4nyAmKJ2kOY9HD
	 /KLLj7nqh5OeTWHLFuKGL2My7OSODUehxuOJBqVWkRq6f5qbOWbwm9nIPqSJiXeNwPo65
	 tKmzWPTPMg/GpGR9Fu2zRd1ffFCtBaLlXTQNXMAUOfDEtzf1NcOKyCR8Q+SrfFg9Mqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YUS6M4rh;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 398D8606A335
	for <linux-bluetooth@vger.kernel.org>; Sat,  5 Dec 2026 06:36:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 398D8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YUS6M4rh
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5adf7eacdso6788c88.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 04 Dec 2026 22:36:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452588; x=1797057388; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aUk6LzucK0wpEz1HMEJA9gXbc7lPOhUu7QsTnZ1QmBs=;
        b=YUS6M4rh3P/N7v0ySlOO+Y0chL8+sVJfosvMtqgt5oZ1CAc/265SO/pEltvoU6AVCQ
         ZlTIXyWE/AHwx2nc3LeSmHNGDixiNxVX3VjBBBHEKE2LmZ78wJLJ0colAboJYv78+uU2
         AxgZYRlSgLP/DEJGNtdFACS8nshsIAhxNcbGxSSup8IgPF1Cj3xmYZvCRRng7ZfOGPd6
         Dro8CqHHYbbS0/0EBhXlD9sw7+z1ZVD7xm9X9412xdch9PvKrKPX8NgabkrulKgUmbcZ
         +mmUUOlqCoLzbisvHNc2f3/MW6+rEgCN7dZPvCLsDpojJseXovKCB6DGnshnCUsbl16i
         o+pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452588; x=1797057388;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aUk6LzucK0wpEz1HMEJA9gXbc7lPOhUu7QsTnZ1QmBs=;
        b=CHDqwTa4V9v2KnKaMT0AtDnhka4wRgRbIfqtuCTvmt2gFnaL8aNCrbZPdmtnOOkUq2
         z5WI5ocmMdbQseSGlbSNdk2EAo7bnYDpaulz3vr8mnonn9Mr4EwNMdQJ0Xe8+Vj876v5
         hqIpnpnEhxglBkzI1GLOHn74Pcrwcfp64nJCqxYz6L8s/s59Muji1G7qZBbDImPDeutx
         o/+LoOkfmaiXC74xk4RPWAGfTSd2u494q6y9mJQ7dElQRvn7aZyZS1+NFsjNYHXoaTt2
         LdgUIUbJH2G6SJWBs3NpLjUahr5UABMjxbWFCmAQeZ2q0xIcYAWajuV+IRBpI7JxuPoe
         +epQ==
X-Forwarded-Encrypted: i=1; AL+hErGl3Z5Kg7tvKQag2P1GevS1gpO8iguEoSon58i0XlVJlmAAti6beqKJccU0iLK5akVUzXyKCjXDsirLgIxqQW4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+YD88xQxoDdIjbe1TMAHPTl2eCibERCqWek/7W4G7MXxdNYuo
	dd6DBZ/v9ZAxGFoWt4eZsxyr7YKWru3/RSbNS8Ce8RVTRUJeOzy1i2er
X-Gm-Gg: AZFdTZdrdXgoFiDct4MncvAn+nOdKR/BBFOff0G1U5OAZ/9Nb6d3ORpSGbE+KwbR8U9
	ibJu9qXL2fzg8VKYtAuorN0CCqFp7XWEnGzuxxvDkEtJBWwg4YZzuFzw8dcgDSlHT1oKpE97k0b
	vol/GhzS33WgTHdrY5nd/wGlPezbRC4ppzaBcwgNXqqewyyI1eq4y1MlshCAV0zxjgTGKBgZZRj
	lmVsz9FUGju5NjF449yiBqvOYcQUJqyFb5lQyH3KFeNu0Qm8nobLopou1Nt/lPNjSLUAL+G3wtw
	OQOBI5rYGvb0P08D1TnL8yfFW1Ckxvqju+7Ru7ndtv5fkwMDaVArqyW0bdy9BUTW4jypfuHVbkN
	ZCp2uVmTJr7z4lEDU1mRo3hj8O4KDIK+3CPTeHzaj4Sm3to0voEuGU0xj+lJKagL+rhVrXTPDOn
	5MxBQ/LzDcmk3NdsVL+iIFIKo5yr00XmhOiOHE3kNkjTP8tfQxOYGQlxR6NQoXklLpZzLHJiqpm
	TXQSP8VaCtMF1+lWhWbb7Rd3EhhLHFPC4gsv61nyD1XvkbLw6GLf1fx813xZwor3S+4hJjIg6rr
	uxJEOAPTSDNHVbRd00/BYQJhTqHPQTKr/zF9O/9o52Cj5mn86pahac1xndl17HEzwoU=
X-Received: by 2002:a05:7022:b162:10b0:1a2:2da2:b278 with SMTP id a92af1059eb24-1b5d70f6af1mr4194043c88.14.1796452588385;
        Fri, 04 Dec 2026 22:36:28 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642f101sm13623915c88.5.2026.12.04.22.36.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:36:28 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] Bluetooth: btintel: hold req_lock when triggering coredump
Date: Fri,  4 Dec 2026 22:36:10 -0800
Message-Id: <20261205063610.2523018-3-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261205063610.2523018-1-praneethb2002@gmail.com>
References: <20261205063610.2523018-1-praneethb2002@gmail.com>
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

btintel_coredump() calls __hci_cmd_sync() while running from the
devcoredump sysfs store, which only holds the device lock. The
__hci_cmd_sync() contract requires hdev->req_lock. Without it the
coredump trigger command shares hdev->req_status and hdev->req_rsp with
the cmd_sync work.

A management command issued through MGMT_OP_HCI_CMD_SYNC runs in that
work with req_lock held. If both callers are in flight, a single
completion stores one skb in hdev->req_rsp and wakes both waiters. Each
can read that skb before the other clears the pointer. One path frees it
and the other frees it again, a use-after-free followed by a double
free.

The coredump sysfs file is only writable by root, so the exposure is
limited. I found no path in btusb that takes req_lock before the device
lock, so taking req_lock here should not deadlock.

Wrap the trigger command with hci_req_sync_lock() and
hci_req_sync_unlock() so it is serialized against the cmd_sync work as
the contract requires.

This was found by an LLM-based audit that checks code against the rules
stated in kernel comments.

Fixes: af395330abed ("Bluetooth: btintel: Add Intel devcoredump support")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by an LLM-based audit, part of research at UCSB SecLab.
    An LLM turned a kernel comment into a rule, and three LLM votes checked
    the code against it. The fix and changelog were drafted with GLM-5.3,
    then checked against the source and partly rewritten with Claude Opus
    5.5. I reviewed the patch and take responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64 allmodconfig),
    clang 23. checkpatch.pl is clean. Not runtime-tested, and there is no
    reproducer. I do not have this hardware.

 drivers/bluetooth/btintel.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/bluetooth/btintel.c b/drivers/bluetooth/btintel.c
index ca98bd106b86..c6cfbfcfed09 100644
--- a/drivers/bluetooth/btintel.c
+++ b/drivers/bluetooth/btintel.c
@@ -1713,7 +1713,10 @@ static void btintel_coredump(struct hci_dev *hdev)
 {
 	struct sk_buff *skb;
 
+	hci_req_sync_lock(hdev);
 	skb = __hci_cmd_sync(hdev, 0xfc4e, 0, NULL, HCI_CMD_TIMEOUT);
+	hci_req_sync_unlock(hdev);
+
 	if (IS_ERR(skb)) {
 		bt_dev_err(hdev, "Coredump failed (%ld)", PTR_ERR(skb));
 		return;
-- 
2.25.1

