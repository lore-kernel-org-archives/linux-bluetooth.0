Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797652130;
	b=1vTkyyjo+JQAB+I58qJjl9Qg4WN8Q47Y6brT1jKvQH03ccN+8Zza5ZFTC2T1Z3uFhPIA
	 +PrBUkQOXpfITYuXtI5wjANSiO5MGy9kK7yyQerJYAxEcMb4iqlIoc+BL2ndpG/+p4lbD
	 BU0N6pjCZ0kxpLFYI2Ptp7UWqVcAupxjx+Tri1+gFsCaFpnAZgI5x1hoAdERsVUE2RcoF
	 8SYt2lLmlDmwtUtxuzmvAC0MS1TZFQD5SIX4N0MZJi2xQwf/Gj57gTs7UOanqaAcm4Phm
	 5dUHc+UdpmONARdVSZ8UIsDzL4/4aUJvbaF3zwOaq8Q3Bz31Iw3U/N1nNwFqV6oWs/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797652130;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=UAXNDRAf/hCI1p8st5CTsEQbN1bFbbJTrd5xd4XILeQ=;
	b=jxMBqE3SeGbS1g7TQz6a84PABMgyf8KVGF2396cJ7I3uB3AEowo2OeYN/8UBlHf/KK34
	 QqcUJZ9jcR9g6bPglqPGfwTApHSulKxaMyy2fz8O8i9Q3OKH63uwBw6T8k2OsmwpxKb6C
	 jc9Cas/yK5bO4GywUzspNqhNFum6KGeFraYD0qJOnUwkqrz94fc558bnyegx7FOxmt59D
	 hp2iTgXt9rQcJHC68UKiQMTOQp8vnn/vezmd2+6belMYgp4MB5lTRn8UVe7VfhdHxTEnn
	 jSgbCG7t7DBsB/N41/38giHqJ7atyZaoBHuBoS6+ybVOmin4PlDGzuR9zuMsZbLeWJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lvkasz.us;
	spf=pass smtp.mailfrom=lvkasz.us;
	dkim=pass header.d=lvkasz.us header.i=@lvkasz.us header.a=rsa-sha256 header.s=fm1 header.b=CWmkiu9o;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=MuHKvgZB;
	arc=none smtp.remote-ip=202.12.124.140
Received: from flow-b5-smtp.messagingengine.com (flow-b5-smtp.messagingengine.com [202.12.124.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0FB6606A32F
	for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 03:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0FB6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=lvkasz.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lvkasz.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lvkasz.us header.i=@lvkasz.us header.a=rsa-sha256 header.s=fm1 header.b=CWmkiu9o;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=MuHKvgZB
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 395C01300493
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 22:48:49 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Fri, 18 Dec 2026 22:48:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lvkasz.us; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797652128; x=1797655728; bh=UA
	XNDRAf/hCI1p8st5CTsEQbN1bFbbJTrd5xd4XILeQ=; b=CWmkiu9oSA8GbL2LkD
	gNH2y2f4nz3ahUM81lflnuIsBBUW/wd1xSM5+pMTTAJ+W2VLreUS9A7hcypKCGvW
	XzgupLg2cbAptH57BsBwVMRM5IYBzPGC5W6C77U/w1J1i91y33ASOrA5SVwJbcPi
	WdMUegO14u4H9vcXT9SQwSaUP28Hjvrc1oiqMZH/sReELysz8kVDvwTNkdW5hZoa
	83oUivjLa7+TAda0on44Byvr3FX8mhPudouCjOKNA+S8nZFqxqiVtP8zogv2/t/h
	iTImzjwqV1/c5Vt/U7sJtNyv7tjjgu6k633RGC5BVr/D/Gkm+6ZlMSWLrqPOqONA
	Smeg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797652128; x=1797655728; bh=UAXNDRAf/hCI1p8st5CTsEQbN1bF
	bbJTrd5xd4XILeQ=; b=MuHKvgZBHRwWYEh3ZiCjU+dz/mgeX0B1m76L+zvRQZNF
	nh6NTRAagNqpfdGHn9Ud+4JbwcljZteZPN8KTs45sq2JZHSYvFCCd3U5+f0kF+KI
	UmogG9YpRlAQySKdtGMjkA+leOZkVtK6Ne/ZKp+k1qfkoolmtG9WcL323w245fcb
	IxpyP3rhzI9yy4vyByVU9x17gWe1Y+Yu/u8xoVOOK1laeM6BNp1651l6TfefTlrz
	GU1ggzNN3ZjQO5OqV11ff09+UtsDPhh1PoU9tBQZrD5CP+1pUbRHvpaNN3QME2jK
	BxDEZ2jDhDyQ+w8EPDCpUMn71GKwPKERYl7VTvkq+g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=lvkasz.us a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797652128; d=lvkasz.us;
	mf=PGtlcm5lbEBsdmthc3oudXM+;
	rt=PGxpbnV4LWJsdWV0b290aEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:W/cJEruY5ftczQJkLwRDUCJf0NVBkTtD3ke/UneNWGHtK/l
	EeydkGRliSSmBETLWkmamkvI+DwC7BkBgtzWzZGJPdikQn9Ll+7RIxN36szMcDoV
	7kxbVMp4JM2+2H4uO8/3Q+nZoKOG0qqk/vRuRqflExjLPZaH5WmWI0doGqQalJ8B
	lfj9aub1+/4pKkxHhR1Qfv9R4fmHkFrSP1ifbSgTvejvWB3TJ1XnNMGeaAqjyKcs
	KuW5nRDPb+aNs3ARfILc9cKwKdScRmc+AN37ZJg+Nz8k2AM8bnniRGOKaTUPCEQ0
	sKx2+dMTGFFSLOLK3UiU3Zy5BYi33rtzzfDR6Ww==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:7ZGFVTAo8yiACfqwU+QXa0hjyanHg+rFuddOOaTHwd8=:/hEbJYC/BYJlqhuALpDY7Ptdipb48IbXlE7UKr9mVC0=;
X-ME-Sender: <xms:n_4la2noVFGUgSV3O2fBS4llnCYE7Am4x03m9iJTph8mCnWoSRhKiQ>
    <xme:n_4la36qDosEIZSsUCj2LQEc4T83AzbnTIFZZ1PaajG7PtE-ta_G--jNF7EFUhOVs
    pxR_V6eAp4OECL7myLk3y8jSa3y7C0V-l77k-HaMkUGMFppswsEWec>
X-ME-Received: <xmr:n_4la0gnbkYNOha47K2CAWMc3otl7J78MDPnr7_inY-8nj3_pAkX4G5JyjAqQIFJjvPCEYq92sp_a7h6gPKlaOmYEi6fIN4W>
X-ME-Proxy-Cause: dmFkZTEKtCxzwrPJwm89rXuNtTQcacTOcO2Hs3mLcWMtiXRjiGeTOowZRJeqtMIglHjyfL
    5HW/zXgUj/+bLUk1disQkznaJudBu2DfJ8hEZDZLat/RLeFWPj1xhzc2UzfhIkEoYhIusN
    4ihEc6nP34zlL2hdi3AZ+i9bCwjqgquTXrBqBDAkGu26UKJbCB0O87kmL7jcRolb9m7nP4
    /arUKqpiLXmq1s35zi6F1uN5kB/YkQoWMdR7LcVgKyy/J8UmiMSTKsigEGUG8zm5X2wdur
    Coog/J5HIqUlsycpGKyLPABNhUDJ9UdU+aP+BgNgcgWvDMSHF4oy6987jGqhbHpNs3ejgf
    eclEIyPtZp0AxkeJ9/of8Rs8qVYuhi+6DTVuV9mLGvg68Xw6cm8f5hWkdrAopCqgAaPsqG
    XlGePlBw+MAMf/ecZkPCVM6Q6opwhJi0UMmRb9+uNB7IrXuIV0/8iG5uasx5KOMzELfuiu
    /d864w/khq+rJaRFAIPD1sfj3qOu3QuMEDnBO09JWJU8CXp4rv5iBzsngvafEQ5cqEsGDq
    iDGXmKlfXhr837UkHb72IpfWx6l2o6KSKcVa20Yn/9tSSKN9g80MaaUfx66DX46mfONlBt
    osZ5TI2g8dBpKu3riM6/PiM9oQxYyA3kCkmH0QfjYblBT7n4oga2WJL8Ygtg
X-ME-Proxy: <xmx:n_4la8Fk-ih0GmLy3HIFErMJFfK0HA8t9DTZF5RvQVlaQiq-as114A>
    <xmx:n_4layQKmzxCxQNpN9abA-pyO1njWWMS1fotGqmSYu7wvnBAv6TjcA>
    <xmx:n_4laxzHOB88jAX7KUMxNB_6KarPDu_xApYpxOUtgIhpcuBT2ORyRA>
    <xmx:n_4la2d9Hkx24Em3-47-Frd0GEFnFZyuZ4sq2YUQtOQC0LMxEe42Yw>
    <xmx:oP4lazbqtkCBuLfKS06JN2Ajy9y-IP5jk9IgHhoi2HTIIhTq-iTqLJyv>
Feedback-ID: id3904a92:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 22:48:46 -0500 (EST)
From: =?utf-8?q?=C5=81ukasz_Lebiedzi=C5=84ski?= <kernel@lvkasz.us>
Date: Sat, 19 Dec 2026 04:48:24 +0100
Subject: [PATCH v2] Bluetooth: hci_sync: skip LE Set Default PHY if only 1M
 is supported
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-bt-phy-fix-v2-1-20db968bfe01@lvkasz.us>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NwQ6CMBBEf4Xs2TVsCQU8+R+GQ4EiVQOkWxqR8
 O+2ePX4JjNvNmBtjWa4JBtY7Q2baQwgTgm0gxrvGk0XGEQqJAkS2DichxV788ZClRmlVAnKCwi
 D2eoQH7Jb/WNemoduXTTExmDYTXY93jzF3l+xJyTsy0LKNGvyjqrryz8Vf84LQ73v+xdbN9Ent
 gAAAA==
X-Change-ID: 20261212-bt-phy-fix-7a8310192157
To: Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>, 
 stable@vger.kernel.org, linux-bluetooth@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?=C5=81ukasz_Lebiedzi=C5=84ski?= <kernel@lvkasz.us>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797652126; l=2927;
 i=kernel@lvkasz.us; s=20260902; h=from:subject:message-id;
 bh=/hEbJYC/BYJlqhuALpDY7Ptdipb48IbXlE7UKr9mVC0=;
 b=e7NXasGUNxAxf+MYbeYS5+OUuhCR+lQoSUifebefsZiljVfy8XJhVNhx26VsSTZ+J+XvMJl8O
 ufX4Jmriao9CYqQ1zaTyURqP8v3fzCHVTS+zXYbcvX7mG5oVMSB2a0Q
X-Developer-Key: i=kernel@lvkasz.us; a=ed25519;
 pk=QC8jK7n/1I5DKDJZLvjBgYuzA6b9N27+TADQB8+iFFA=

hci_le_set_default_phy_sync() sends LE Set Default PHY whenever the
controller lists the command as supported, even if the controller has
none of the LE 2M, LE Coded or LE HDT PHYs. All it could set then is
1M, which already is the default.

The BCM4345C5 on the Samsung Galaxy A6 lists the command as supported
but rejects it with Invalid HCI Command Parameters (0x12), even for a
plain 1M request (all_phys 0x00, tx_phys 0x01, rx_phys 0x01). Its LE
features are ff 00 00 08 00 00 00 00, so there is no 2M and no Coded
PHY. The init fails with -EINVAL as soon as the controller is
configured, and the controller is closed.

If the controller has none of the 2M, Coded or HDT PHYs, skip the
command the same way it is already skipped when the controller does not
list it as supported.

Verified on a Samsung Galaxy A6 (BCM4345C5) running v7.4-rc6: hci0 stays
powered with a configured address, and scanning finds both BR/EDR and LE
devices.

Fixes: d0b137062b2d ("Bluetooth: hci_sync: Rework init stages")
Cc: stable@vger.kernel.org
Signed-off-by: Łukasz Lebiedziński <kernel@lvkasz.us>
---
This came up while bringing up the Samsung Galaxy A6 (Exynos7870) on
mainline. Without it the BCM4345C5 controller fails to initialize, so
hci0 is closed and scanning does not work.
---
Changes in v2:
- Also check the LE HDT PHY via hdt_capable(), as pointed out by Luiz
- Add Fixes and Cc stable tags
- Behaviour on BCM4345C5 is unchanged from v1 (no HDT bit). Not tested on a
  controller with LE HDT support
- Link to v1: https://patch.msgid.link/20261212-bt-phy-fix-v1-1-f876603b5d19@lvkasz.us

To: Marcel Holtmann <marcel@holtmann.org>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Cc: linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
---
 net/bluetooth/hci_sync.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 1213df28abd8..094cba336259 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -5743,9 +5743,12 @@ static int hci_le_set_default_phy_sync(struct hci_dev *hdev)
 {
 	struct hci_cp_le_set_default_phy cp;
 
-	if (!(hdev->commands[35] & 0x20)) {
-		/* If the command is not supported it means only 1M PHY is
-		 * supported.
+	if (!(hdev->commands[35] & 0x20) ||
+	    !(le_2m_capable(hdev) || le_coded_capable(hdev) ||
+	      hdt_capable(hdev))) {
+		/* If the command is not supported, or none of the 2M, Coded
+		 * and HDT PHYs is, it means only 1M PHY is supported and
+		 * there is nothing to set.
 		 */
 		hdev->le_tx_def_phys = HCI_LE_SET_PHY_1M;
 		hdev->le_rx_def_phys = HCI_LE_SET_PHY_1M;

---
base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
change-id: 20261212-bt-phy-fix-7a8310192157

Best regards,
--  
Łukasz Lebiedziński <kernel@lvkasz.us>

