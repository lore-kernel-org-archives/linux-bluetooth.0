Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625199;
	b=zbOWCgCxTctANhO+K5W+6UOxBSiKzZMVm6TyBVhIfGylZI5UWqLzIH9Cpkj3S/c9g+P0
	 hQpTLnKgxaeRXj6631dj/XemPSAx1HKbpAn93OJkK7UpBpaDa0sKMNeItrKZD6T2NBq9K
	 5Ei/9SF86oRgv9eWAgyWP075OkxcRxtitsGiFXTyoioXXJtJM4xOOfHVpsoLxxjuaYVp0
	 bJnc4kz0RfKbQqxKefm2qJu4xHhpKiqxsbFfh49wrO8sZ8Erc+WMaJGdZ4WE7aOiACKPW
	 pAot17hk+gUfPlNC9NrQWuY4PWF8DOQbsIzlktZIdyXJfgbuUqKEut9jO/12o3wyAjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yVqgBcvxV3qUCXv5ffL/lnA3FusgxACgOmPbXtvKoiI=;
	b=nxxiQrcYCJYYn8RG21/VAEnHBkOzWkB7u8RpTjOLcEXmutAGIuK8ZvowyujDYP1RJhCP
	 Bw81xMgoGBOya4dnCV/jIY7f+F8BLU121SNGIgrUAJDD/rAIRPkfYz5EgGBL5S89M57KU
	 fbvaJ+nD0ISjkl7B7LUGKdRR/xr961UMB1sJ4JKbyGPe2RTazOkSu+iXg6Cx53QXt12A0
	 taMfymE/OD223cYSwLUgwscYkcuIGKJm7OTIUK6gnng1gvWdTMuRAPP2/nc0NEl4m2NDz
	 56KBnnEqEvC6Q1mD1dHlyltT9NiiBF+Ban3OppHq6BgXiIXZRw6suyQg/Ex7VttMfdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TlatO5BH;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5D82606A32D
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 20:19:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5D82606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TlatO5BH
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso1889153f8f.2
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 12:19:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797625197; x=1798229997; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yVqgBcvxV3qUCXv5ffL/lnA3FusgxACgOmPbXtvKoiI=;
        b=TlatO5BHT02KtHCCzEmP1NCToHVFZ3Oc87DhDMr8VVzS874qs18OkCzq/jK+U+DnoY
         osGjFrsDGLZDPbCRiUL9rNOpSP26OFlWOin/6v/8jL1ppAHMjmVfCchNsZrbyRIANSah
         wFIAlmIb15en62Psw1ITQBCedAeaDvN46/dAfispMZWGLW6sPKdKEJfLr1zvRikHJECO
         ficaz+eNzV8axTvNtr/CL6y7ke4F/OQgE+DBr9R5utR1wayFjr+Aede22U1ywzfL0ydv
         MWJ7JI+9/mUYJacO5SeQqcN2+R4RaPo1Lq6VnWZ4zh0n66PasO12aaqZe2PiWjyKpWfW
         FQPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625197; x=1798229997;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yVqgBcvxV3qUCXv5ffL/lnA3FusgxACgOmPbXtvKoiI=;
        b=e4CWsuWVhej+Q2JVwQh2WRjKBAfHGk/1r72TJWjqcyF8V62xZsd8cofNMoeQfp9MbJ
         nJu0kWdo9N8YoaxtfX5KxWIx/BlrkBrt8QYNP1Xv8C7KK17eODXXrMWqv24F7oDaFJpO
         8HkQdOu+TAITy1u+BiZeyMG8ypsryjB+BGPDvSWWqIb2woV986bxGoivbU0o2v51g7xo
         Hpmz4ZXlN4BnAHe6ZrUArly5jkUWRFe2weF+pukQpCAU8j4uVqnetR6MGkbC9+PihgFD
         QdAccqqyokdcDrfr9nenoQAgBxZICSZVGp8BXgmvqNB6R8ckrsbEkzTPl/cb49bIt5x+
         XVCw==
X-Forwarded-Encrypted: i=1; AL+hErFqtrtzL296GOPcFMtpzaEtrcQ2zLe0uaaMfY2IFw5Eu1F6hTS6SmVgTQOQBjokL48Id9K6ktoTCLA7xnNFX44=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSHNI3SnwvVTdbSndRIRvR91Ak/Kp6+b0E2QoC4kOqjqoBlfnT
	WfG953ecP6C7DZMCvtnEzTRFnl/H3ZLmJb1yPZ7Wi24AF2l942an00K6MxE3IXJs
X-Gm-Gg: AZFdTZce3RnKs3FBTA2z9U3sPYVahb8iGEx8ylaxTVeRbutsygiwZzhILVCISLkquw6
	f4S8aUDLF9mSXdcFya6CH8lYR6uyfavYpuMQ2mEboEbE1NvPU2JU4aBBMItcv22+9aknOkOo0JW
	hyUfgKwsUfjThiaMSZ0ok2YqNXFJyjBOmWh7o5OcJody7BCju8fCvo0nz0yxqFx03kb+O29qXsE
	r7D2MzXoY/FDydSa9/FtPsCzapMOFLf7uF+8bj3pAoxsInGlr588itV9zSUl+QTP8r4S23dvUXZ
	MuoP/owDMjpPqxgCTvwOQQKBDdX0H7Oubuy6ktRqDmvk1eWe0fN02HqfAUkLW35CAfxZZpF9RpI
	Cy8apXgOFK665K+gftBDZW9iNCY34TY+WFtKt3ZFaP9i8bMPp0/nFcViM+QYvbwWpyAjgV3WAsT
	f6YPA2GLra4E//rWB8dXg02xlEjfkrCIFn9i/XdsLJQIAnS6tvnx73b0m0W5gxdat65E2KnkTjO
	eJpCxDRHBdnbucXtP1SJpaSuaKUfAclvyMNU3U+BquJxvvtINPHF+tetlPZo9f0yiPpFiOCJMfI
	0s/yon8PVEQyvjSV8DgZ8Q0l7ZsSwsHURLDOb1/dC/YcJv8RUbUp7rmq0D2ls2XVuoc64d4cbdj
	TaShMZ1g1bLzeft/S
X-Received: by 2002:a05:600c:871a:b0:4bd:8c0a:3193 with SMTP id 5b1f17b1804b1-4bd9e0a5ed6mr121096855e9.9.1797625197260;
        Fri, 18 Dec 2026 12:19:57 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm16844001f8f.25.2026.12.18.12.19.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:19:56 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	linux-bluetooth@vger.kernel.org,
	Kees Cook <kees@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [RFC net-next v2 4/5] NFC: nci: Use skb_peek_linear_obj() for notification headers
Date: Fri, 18 Dec 2026 20:19:26 +0000
Message-ID: <20261218201927.1956829-5-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218201927.1956829-1-christian.sagstetter@gmail.com>
References: <20261218201927.1956829-1-christian.sagstetter@gmail.com>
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

After stripping the NCI control header, four notification handlers
check skb->len and cast skb->data to the type named in the check.
Use skb_peek_linear_obj() to derive the size from the destination
and require the entire structure to be in the linear head.

Keep the existing -EINVAL path for short payloads. Leave the credit
notification alone because its size depends on the number of entries.

OpenAI Codex identified these callers and drafted the changes and
changelog for KSPP #140.

Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 net/nfc/nci/ntf.c | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/net/nfc/nci/ntf.c b/net/nfc/nci/ntf.c
index f5c9a8ab7..c16eb7907 100644
--- a/net/nfc/nci/ntf.c
+++ b/net/nfc/nci/ntf.c
@@ -33,11 +33,10 @@ static int nci_core_reset_ntf_packet(struct nci_dev *ndev,
 	/* Handle NCI 2.x core reset notification */
 	const struct nci_core_reset_ntf *ntf;
 
-	if (skb->len < sizeof(struct nci_core_reset_ntf))
+	ntf = skb_peek_linear_obj(skb, *ntf);
+	if (!ntf)
 		return -EINVAL;
 
-	ntf = (struct nci_core_reset_ntf *)skb->data;
-
 	ndev->nci_ver = ntf->nci_ver;
 	pr_debug("nci_ver 0x%x, config_status 0x%x\n",
 		 ntf->nci_ver, ntf->config_status);
@@ -123,11 +122,10 @@ static int nci_core_conn_intf_error_ntf_packet(struct nci_dev *ndev,
 {
 	struct nci_core_intf_error_ntf *ntf;
 
-	if (skb->len < sizeof(struct nci_core_intf_error_ntf))
+	ntf = skb_peek_linear_obj(skb, *ntf);
+	if (!ntf)
 		return -EINVAL;
 
-	ntf = (struct nci_core_intf_error_ntf *)skb->data;
-
 	ntf->conn_id = nci_conn_id(&ntf->conn_id);
 
 	pr_debug("status 0x%x, conn_id %d\n", ntf->status, ntf->conn_id);
@@ -918,11 +916,10 @@ static int nci_rf_deactivate_ntf_packet(struct nci_dev *ndev,
 	const struct nci_conn_info *conn_info;
 	const struct nci_rf_deactivate_ntf *ntf;
 
-	if (skb->len < sizeof(struct nci_rf_deactivate_ntf))
+	ntf = skb_peek_linear_obj(skb, *ntf);
+	if (!ntf)
 		return -EINVAL;
 
-	ntf = (struct nci_rf_deactivate_ntf *)skb->data;
-
 	pr_debug("entry, type 0x%x, reason 0x%x\n", ntf->type, ntf->reason);
 
 	conn_info = ndev->rf_conn_info;
@@ -969,11 +966,10 @@ static int nci_nfcee_discover_ntf_packet(struct nci_dev *ndev,
 	u8 status = NCI_STATUS_OK;
 	const struct nci_nfcee_discover_ntf *nfcee_ntf;
 
-	if (skb->len < sizeof(struct nci_nfcee_discover_ntf))
+	nfcee_ntf = skb_peek_linear_obj(skb, *nfcee_ntf);
+	if (!nfcee_ntf)
 		return -EINVAL;
 
-	nfcee_ntf = (struct nci_nfcee_discover_ntf *)skb->data;
-
 	/* NFCForum NCI 9.2.1 HCI Network Specific Handling
 	 * If the NFCC supports the HCI Network, it SHALL return one,
 	 * and only one, NFCEE_DISCOVER_NTF with a Protocol type of
-- 
2.53.0

