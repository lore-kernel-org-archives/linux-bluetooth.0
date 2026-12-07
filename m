Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633284;
	b=epqF7yWnr829OAlMrcYzgZa2KCfuKP/bXPD9XwtsoAYn/rCgbKfhcqMvgJQVZH+dCDWi
	 zeJcnTv5DnIPgkaSsvbPCRy5HUxrvdpsuOWEFA7B8rFSpPjQSqVhEy2S2vQ0rzNeLT4bU
	 Ss2DhGe+RO1aqSJP7qz8v54SuBEvN6j0dPqXvmvUWKAC2oLmGW+iPZemtr/wZCeN0b8a8
	 Q3F4JoYxrWuYqz5xm83zP5duRd9QsWfjs7BKtx7+fYQ6XWyFqiQSvc+oM/SNZhRV12bir
	 149hQ3LrgftMb9cN5u7VwIm9tivSRGlKP8TIBoWFacHoFvArrr2Pq1AqdWt3loNniUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lYOJ2ttjynOvVIjFzqsPkoK9b6K2BGrh+vdchokrERw=;
	b=YLp97aZRX0iymSi1/Kipwbl8UsTcD6yc0o9YbJolD94imBKIm/EqqgnWgtJ07qOJnu/l
	 g2GQtem02g4x5bb8DwjOsuT2o6k1JIpRzKMgVeE/KqlyRQRiiN4PiCDdXxU3Ys175ep+g
	 sey3AmhqIjCVUnhvBXLi8fycNzE1tcOY0d44lRI9Ua4a9BnvPkq0nDY2AQE6XRWpm/Sm2
	 /pnPSiS+SkuzQyaGflKL4FmvUyJNaZe7t2wiXWEqJ7WrWyJ6Kpq98N2rWrB2hgOsDTV3y
	 k3p3J8+oGFFW5WRj/7CfWPuBiH9oqgXcnKWu3zEm31V0cQ6rLhqQwDbY4HkrEsMWyVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BA/ViB4x";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE85F606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 08:48:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE85F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BA/ViB4x
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bbe5374f4fso1893025e9.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 00:48:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796633282; x=1797238082; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lYOJ2ttjynOvVIjFzqsPkoK9b6K2BGrh+vdchokrERw=;
        b=BA/ViB4xOmEDM8TV+cPsQP9bwzvZAVSlbU6Rk/OIjZvGweFLgrKJW4b4bgHbe2D7ED
         MrBoPOzEJ2w/RdcRCsP3aFcCCqQZFPy0kKPqZa+b9+rz2Oyu6gwWOepzZQBupT/WAsGR
         mnKyIkmffGOTO0aC2xinHIBhC24s3DnugMBaUXROSWB+s014U0XeUWiosqadRMen+qLM
         W5kXDFiPtW0Nsx/SrNV8E8KXPIyHVRS/tKkKqe/zEDblWptwkLkJZOWNpRyFK2Y9cnNb
         wMs8uV5TMg4Rt0MlQWlszxRtgND7TuZmUplHf/AqFa2Qapmy2WyAmjt2q/ew1GRcRo0k
         IUAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633282; x=1797238082;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lYOJ2ttjynOvVIjFzqsPkoK9b6K2BGrh+vdchokrERw=;
        b=hAPpPt0qQAvQYltkPbJKoREk/btkyju4W27Fjz9v/uvz4U70pJFJNrXQ0RWNkn1BIV
         G5iSQvlxGcYBf7MZDpxC/QZOhi/+d0sRtFgOrW31sZGWIGzgrGtPH+E/8I9nn83JCrmm
         5BtSgmulZOWXCAPQ9mVh4x2sz/Ae3GOyT/yH/Hhe8B+/Iagn1hGckOXWnb9XzWRFzIOR
         is8YQ6yO5Wtrst7tltiBWbEmpMExcJMLkxuqjryCN2YzkEPZe0JW7DB4y33+Em6mz2oO
         e19vzUP+o+GBAqQcJOvPPHvh0hDBQcY7n9124Z0N36fNIdcXN5Qsxua8V93WlHv68utq
         PFMQ==
X-Gm-Message-State: APuU4Z8e5GuzFN9Yzw2VAg5qGNrZknqx7skL4gVCGODZUKyY9LFXkhyB
	xnnkFeYZAwyahumxoUw2oF6/wawDWNQIBkfGnkZ4qGFo32Gg15C2ogeS0NuYNY7C
X-Gm-Gg: AZFdTZf3096MzBvMaO7eGAgivryOuiUTEFEObGAiXQDF+QCJs7rB0faUmbkEsvThsVr
	BKicosO/6IYsSeW0l3iGuEujfSHZsrmUbE9ed9LevuHhMNk9JMql2jo0DVe6XQ+c4izAlyFi55M
	w23dwF4pi4Ia8v73GkmXjJc2DKsfk5v4z0oExJhZf2Hg+pvBBpR7n6CzU2u0hthmdJRGT8B5LPN
	hWdkO1F6p0li0I7My01ak0hTGRGkrS9xY0Zw82osgB9TDydnTsI4mFvux2gBr3moYpTGR/vycLE
	9u4UlbXbd2tsyCfPIvs3tqubiwrbfChRrqIQhKbuODlYvvWpFE0Zdb8O8U3ENvUoYw9oHcAMdX/
	wprShFAThQaLCsNuMEJF0GOPfal+cnj/q/7spfzxxeJhz74AW5o0xDZxL1pMAWVFSDwX0sWXoKD
	c3Y6pWb7boJKsWLU82UMlhH1cy23eaObU3Zflv2TSy5P8nD+Xn+4NJ1JT0F3wuDxQZx2FRdnoVr
	dsU3TsfIkfjkpr2tHv3uNB2k9W2KZqg8IQGet+HwJVe+7RrdyuieHyTSsbonVKlv8t/SFdn0rzr
	MLF04S+D4jqwA95pT0QdYP1RYjUErND0lW/9cd9LEjwtncoCS6ivoLiQ+wOIJewCOL1uvGf4cc2
	z+qAjzUz6LYObeJ2MRg==
X-Received: by 2002:a05:600c:502a:b0:4bb:bec2:33ee with SMTP id 5b1f17b1804b1-4bbf109d05amr151682365e9.1.1796633280815;
        Mon, 07 Dec 2026 00:48:00 -0800 (PST)
Received: from localhost.localdomain ([193.255.169.14])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2ac245sm247032445e9.13.2026.12.07.00.47.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 00:48:00 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
Subject: [PATCH] Bluetooth: btusb: use dev_kfree_skb_any() for deferred TX URBs
Date: Mon,  7 Dec 2026 11:47:57 +0300
Message-ID: <20261207084757.80347-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btusb_resume() calls play_deferred() under spin_lock_irq(&data->txlock).
Commit 0aed540213bb ("Bluetooth: btusb: free skb and setup packet of
deferred TX URBs") added kfree_skb() calls on that path: in
play_deferred() when usb_submit_urb() fails, and in
btusb_free_deferred() for the URBs left on the anchor. kfree_skb() must
not be called with hardware interrupts disabled.

Use dev_kfree_skb_any() instead. btusb_free_deferred() is also called
from process context, in btusb_close() and on the failed path of
btusb_resume(), and dev_kfree_skb_any() is safe in both.

I noticed this while handling a Sashiko review of the same fix in
nfcmrvl, which was derived from btusb. Compile tested only, with W=1
and sparse.

Fixes: 0aed540213bb ("Bluetooth: btusb: free skb and setup packet of deferred TX URBs")
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
 drivers/bluetooth/btusb_main.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index 7d510c399..a3a5751c3 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -2131,7 +2131,7 @@ static void btusb_free_deferred(struct btusb_data *data)
 	/* Deferred URBs were never submitted, so their completion won't run. */
 	while ((urb = usb_get_from_anchor(&data->deferred))) {
 		kfree(urb->setup_packet);
-		kfree_skb(urb->context);
+		dev_kfree_skb_any(urb->context);
 		usb_free_urb(urb);
 	}
 }
@@ -5014,7 +5014,7 @@ static void play_deferred(struct btusb_data *data)
 				BT_ERR("%s urb %p submission failed (%d)",
 				       data->hdev->name, urb, -err);
 			kfree(urb->setup_packet);
-			kfree_skb(urb->context);
+			dev_kfree_skb_any(urb->context);
 			usb_unanchor_urb(urb);
 			usb_free_urb(urb);
 			break;
-- 
2.56.0

