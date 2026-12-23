Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043464;
	b=j9S38NVLgiMgka9bp9Er/eJnuRGr0t9/+W0TBismy8vyODjIZMreqVsXgvZSQK+RPeqg
	 PVnF3Hv5USEYEvLAa2/seRbgIl6LIxn+UxsruTppg5R0Kj5khHZ+9tRVaPKM8/a1ATKNI
	 Wom1kltJLb7WhPI//xViUaSOxzFQFQ2awJz8+WNLGPQeV8CjMIImLGJZ6+hh8R4LIVWb0
	 nDTsXKMqtbgn0tf6x2hyqY/VPXs4ONZ6Uv82UgRTJs8RtJ7X5YkVdeTBAB3VqtNSmuYaX
	 u1IlL0Rp2zzjTrb76uHnIAXGT5a/yDPDP6QM+BOjx6Ulg8xgevvXQfn1c7WfCvkuwnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BoUUgWIUU5tows6pKPYUlOWqW+9GCjU5YrBEibgWZxc=;
	b=B/fddAhMsHf7aqMK7DKs6JSQnyO3FDsEL2ogkryJTtSdlYv7pWb4RSDD8xcmu105kP3x
	 y7tHS+LzBar6sxqGAL8C3dPxB74GMg/revJv6GSQKY5tUSPkcDsWkZ7Nk2f//7ZQFADRP
	 72i1Uw4QLpMLTxag1ITQxHNFpnAjAPiErmXsjcDO9ZR5Q/cPW4Dl9z+v03YaGMn1wuOuj
	 Zmh3ws2dXNYg9aj9tE8gvboDedIMFrDcP7UQGdSqP3T7SP15PYNmhU9OcW+w1NWdo5zNz
	 OroO4RLoNckrlhQGzGpcF4Hh8KH8Z6wN+Lj1jmg2+MxvlBAGjwxWihAC1SNUiflrAFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dtQP8aYn;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C67E606A338
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 16:31:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C67E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dtQP8aYn
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-702fd86d674so1996296eaf.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 08:31:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798043463; x=1798648263; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BoUUgWIUU5tows6pKPYUlOWqW+9GCjU5YrBEibgWZxc=;
        b=dtQP8aYnRfvM2jbdOXASm2RUUL8oOb+JdSi5Kablnod4LC1XhuS+N//Crsb+eJ6K1p
         Dh8qiWG6enmAMMUkz8WA6SFlHy5kchNe25fSZixPRG9Y7TLaL0sTvs3KA6kn4sKnL9F4
         +PxCCP/55yXsSl609zRX2beQxzuI4KJX9SZsFz4cHe/05wOu/7O6DwbdkkWVQ0T33iBc
         0kXnzG1/gsx01VC9HIZCuDEZr7qCUxzDlEEHRzydTaWWGo44vxOgrqxZqUlDPxyMjB2C
         VwJ9WP2iaM1uHyOdSU3fe+HsfS7hbH0LICQSZ/ZoBGNgjVY8CkONzR1fN3Z+fNUcejgG
         Imag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798043463; x=1798648263;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BoUUgWIUU5tows6pKPYUlOWqW+9GCjU5YrBEibgWZxc=;
        b=mP559d1NqVUThDoqxndHdRn9OpPVj96LNv52OhfyXiAZ7072fEn06a1LVGJ1mZa7iz
         m/rtXwH1vxfI4lHyxE/bv6r78XEWvZq4HC28IxTucToJnlicYAXpcW1BYnOqWV9QgNmy
         258fc1WuvKfmFunG9G2MhXxK0E2V0BGTTrMkq5pDfn3Nc/BuHYOAF0Ly+9pChLvVKroe
         mSB7lvDxjMtsZfGkfcXmlQtpOAJ78f5vdTA62fbS7scvjH+Tl60YjHHacCQ3Lk5Shx0U
         woGoKUxyZwlfWDIKZBA2l2t5tb47qKqTij3ROveFQz2V5cE6GvTOd4TN6j+5n4/8RqfT
         nF2g==
X-Gm-Message-State: AB4q+uG5VIMi0MypNi0ZQdxRd7HnkU6Jdz4ZvAwlZhOoGcf9KZ/Wcy51
	LRKQ59+RNcrEamz8gsbD4q2n/ycsXBmXHekTBA1M+taNSRh3Z1lDv3wu
X-Gm-Gg: AZFdTZfgQkSQpBO3cHaWriM4M6WrN81ffAk1OGAKrDAQmGesgx2h/5Gw96LuYsmoCV6
	GD9EX+bg3ydyPp/WeDc1OOLNfhN7tIQjJ1PExBbgIQuKOKnd7izuWXuU2L/qP6zruvvjDo0wFTJ
	kXtFPJ6wXO5Lkr8Cz6TZrtoJg3oMZU00vKhvEpskUumOXxpsq60ra32P5YCCmTIKBE6Dj7bLND6
	6FQ1T1rTNdg3EHQXLbyiOLI1/tKZsESAlPI5Y01CRFYZMjgAR8DcJ6ziQGtiKfeWeOPCDZOLpX6
	2BclZsOGSe8pJYzqGF65hqY0bxv1OjfSKRMfBFFwHQW7g8qcRDFgCxXUo5+/fAt4njK3yfZeajv
	J+0Sws2iYVcUiGeBNctAKBJFF447yycZWEiYQQk8EuY5+N5+s0tgvtoYSzGjTP08uNQITPUDCrb
	6Wx1G8pucPCbS06D7e4K/z/2FRRAW4Y0WgdgqHXAvY9E5/QhqIBLi/9Ems0pdEP3tpTcDtIMkny
	TxrnVssb5bTYUw/d8DTbgz/2QIX6hWsutH1fEhx99iKybDfFsL9+5IQWbCAJjYTU1Nn0Ero/cg1
	146qzOfpgyRwB6bcJRvldfbXAS2jV96Sl752WiA0jAmoGIavSkA02VHrZEjrS5V/wovWGEsnAr8
	we4GxQz/NoaYU8aEnlgMwp1ceXFOdN6ljULBNMJw=
X-Received: by 2002:a4a:e90e:0:b0:71b:436b:6f91 with SMTP id 006d021491bc7-73ac4d773b3mr4770461eaf.40.1798043463483;
        Wed, 23 Dec 2026 08:31:03 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e60e175bbsm10529218eaf.2.2026.12.23.08.31.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:31:03 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Sean Wang <sean.wang@mediatek.com>
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH] Bluetooth: btmtksdio: Don't abort WMT command wait on signals
Date: Wed, 23 Dec 2026 16:30:59 +0000
Message-ID: <20261223163059.3461166-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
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

mtk_hci_wmt_sync() waits for the answer to a WMT command with
TASK_INTERRUPTIBLE. It runs in the task that calls the HCIDEVUP and
HCIDEVDOWN ioctls, so a pending signal ends the wait at once and the
command is abandoned. On shutdown the driver then closes the device
without waiting for the answer to the function-off command.

Wait with TASK_UNINTERRUPTIBLE instead, as btmtk.c has done since
commit 099799fa9b76 ("Bluetooth: btmtk: Fix wait_on_bit_timeout
interruption during shutdown"). HCI_INIT_TIMEOUT still bounds the wait.

This was found with a static analysis script. The hit was then checked
by an AI code review agent, and I confirmed it by reading the code.

Tested in QEMU with a test module in place of the SDIO transport that
answers WMT commands after 500 ms: 5 HCIDEVDOWN calls that received a
signal all gave up the function-off command without this patch, and all
waited for its answer with it.

Fixes: 9aebfd4a2200 ("Bluetooth: mediatek: add support for MediaTek MT7663S and MT7668S SDIO devices")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/bluetooth/btmtksdio.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

The fix, this changelog and the test code were drafted with an AI coding
assistant; I reviewed the analysis and the change before sending.

An HCIDEVUP that receives a signal still fails with -EINTR after this
patch, in the next __hci_cmd_sync() of the setup. That is outside this
driver and not changed here.

diff --git a/drivers/bluetooth/btmtksdio.c b/drivers/bluetooth/btmtksdio.c
index f63a05f6c6c6..e4d73dba7c08 100644
--- a/drivers/bluetooth/btmtksdio.c
+++ b/drivers/bluetooth/btmtksdio.c
@@ -202,12 +202,7 @@ static int mtk_hci_wmt_sync(struct hci_dev *hdev,
 	 * WMT command.
 	 */
 	err = wait_on_bit_timeout(&bdev->tx_state, BTMTKSDIO_TX_WAIT_VND_EVT,
-				  TASK_INTERRUPTIBLE, HCI_INIT_TIMEOUT);
-	if (err == -EINTR) {
-		bt_dev_err(hdev, "Execution of wmt command interrupted");
-		clear_bit(BTMTKSDIO_TX_WAIT_VND_EVT, &bdev->tx_state);
-		goto err_free_wc;
-	}
+				  TASK_UNINTERRUPTIBLE, HCI_INIT_TIMEOUT);
 
 	if (err) {
 		bt_dev_err(hdev, "Execution of wmt command timed out");

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

