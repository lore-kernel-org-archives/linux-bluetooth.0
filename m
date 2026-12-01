Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151815;
	b=0Yhx57FR0G71Gi6piwonkpoDmqRF2pIn2ZiFPrWK0N2R8VRlOAURbYRIsa+FueplUsKF
	 ALL1X3zKS6Ah6UdMkExZwdR+TcseVVirr71D7cIm+Sy2W+sfq0GWgVDgLLjaXbTHuQSdI
	 bt1UEUP37qPWjA7pRdU/ZvFJ9s6WOGc8cHH1kRkoiNL5q/8zkcQCnaEcIF8fjAtFFoiLF
	 rx1+D0P+IePAvz5VwcFY5FiDeETqjpjWMTf5gql6teLfqStSMNnLn+jzFWocuGH7PwxN2
	 djNlUUHIowswtkyH//VW4ovZ9mjQNxw+bFCrk1VzoPzU7zjX8Gu4dRIgiH3g32lmsFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VlAtGR093UfkMe5NN9kd/SmEweZbhd2t93L82zWRhP0=;
	b=ymVyM4Hj0h1s3UfTyO2wUNf5CVDAQcZTgeGxjHPRAidPUIyCIbqph0p5ovaoD4cUzHyc
	 3LZnwzKZysq98hLpzgyMrfJXlgr9xLr65wkbJqmrT/MKPfUcaHNuSN7pd59i6vYmXv5Yy
	 AkHKT0dY7ULIUzJ0GyghH993Ac+okEsWbKxT92e7vXaxPPn0UZU3nlaEcjz6XSYWrWhIz
	 3/ZGq1Lj7hZP1fksXjqNT7rZHUrdtypt0mtFXbRJr1zvXFZ3FmTQjQfDpfLhP0Uw9NmZQ
	 0lWQ8rMKILDUkQGNsEeWx7IbDHHPqHP9GHZIGcm+V3GZz2in53q7lemsJJXx0KhRCGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fI8ua2BQ;
	arc=none smtp.remote-ip=209.85.217.52
Received: from mail-vs1-f52.google.com (mail-vs1-f52.google.com [209.85.217.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEDA1606A322
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 19:03:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEDA1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fI8ua2BQ
Received: by mail-vs1-f52.google.com with SMTP id ada2fe7eead31-7d2dbc0a8d4so4069322137.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 11:03:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796151814; x=1796756614; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VlAtGR093UfkMe5NN9kd/SmEweZbhd2t93L82zWRhP0=;
        b=fI8ua2BQtBdWPPCTIEJa8Ch9FR9F4sGeHukuMSNfevFYpSp3YUHPqDzMDyxXAyZ2nG
         CKWgXLtRyxGVE67CvjPDqf8yMMlucV7mHCP6xfneXGp7rd2Ixw5gd/6XWctfxNyekfuJ
         gVhIHfZqbEaLfB4HRqpNjT1GveAYZaNOrgW9NFJ9zYHN0Ws5I+qbTCIugu9ti0BEthSW
         GLp3yIv88wVg1OGA+ZHGeDvBOolCHjBDK9Dt3M8FNgyyYRdccWyYbnGMyzJa5xssh+gJ
         13yd0L85u9ih7Y5Zs96PS+gtxhJ9RbQuEF1W4tTBewJyln+RpU+3t2VW15h6Wn8HMM3l
         NfcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796151814; x=1796756614;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VlAtGR093UfkMe5NN9kd/SmEweZbhd2t93L82zWRhP0=;
        b=22ioJNoaUqoC1NAsBFPbmp8GyuvXzimRRH5XHqdwSPkKr0CRWbovs19eN+4UY5/vH5
         Jc76YPaVS/IxRZi+dKkET+6NTzpy7eZkHWPregN9LIorpiGiVybqOSPkpyARiOECsxEb
         QWaUD9qTVpyPcsdI5bnRNJyB/xU5gkjn9nrTd2sZ78rEKlqlOYzflW6U5pnuaKpJ7ATJ
         1W9ANu9sEB2wi0VsI0w4jty274A1nrlXroqrKrdJw8trRPku9IDhLLyzUJaPFxMLCGHQ
         dcv5TVM+ggD7/oMT5gaJXCqdfzQV1gKsT0xG5lwkM5H5fxtUUoTXzK176qjCD59yiwOh
         xC6Q==
X-Gm-Message-State: APuU4Z/jwUj/ui6zqPiZFjPTOq0sheEtskEObl5upuCStl5JMtwNqqPv
	Bxu6bhhpuJxaoG9hdVPzdPlwlVaxq8Gn8e0JgN7wwQHa1VuwuI4bacgOGBZXgsMG5w0=
X-Gm-Gg: AZFdTZf0u2KcyN+3n0Z02pStCzuL52O1JDu5F8YXIpu2veDioQzdrpJslrGUc/0iRYL
	PCQdQDU+e+FWTnf4HGnmCkazkYvGkE7lEqALqAiPVzDLbz5tb9tBEcGTyG5qFcIzQkrZAtzsKj2
	m7c8Jp4iqJG13ZyyYOkayOL9yNj9ekQ/Zya1PWTWU+qrz8JZ1uyVaixS5+g6ZuYUaDTpRL0KRDM
	4V2FZzrTBSNFPGMUFLYTb+2W0UlUto+E/Z9fIWWQmy8eZhLMDxDG0NDyTlVI6DDF0BY3nkzWKl/
	92s2JFfTBsBkLCX94C0T1sak04Y2a8yHdu44Gahqy9YBsRyzFSxqS52VWuH9GQ9y/8oBazYx6OI
	HV4ciUEc+Ry0umWK+eUQzjejnLdl+VzdtkA701Njxuh22uwj+NTXdB2O375OgoRr4oXmotp/yYK
	cZXATETbTVth3YyhuP8v4JQCvBG5Aqn1/dA78S7iB5RJUGWev9GDg0/OIPK/Wb4ItA51xhGwnDs
	U3cqEYgRbp4gxLbQ7i+KzPwFiJ4fdFyVxTcjUJAXu7xfyKRn4vU8U8heZ5tlI/hVoXMdMQ+j1hB
	t4AaxnMLhKX4wt9QrJIeggpENxfH6TFuCD0mO13rq+2obbCQwscV76YwvH0yqyMFsLTZJYVXLXt
	kaLqJsxHf7KY8c2v6eMf3oTV5BJX7tznK8D16qK3w6zhzBBU4cTjdWM4cS4FxXGVUUKO95SGvPN
	Kx5Q==
X-Received: by 2002:a05:6102:f86:b0:7d6:5e38:3418 with SMTP id ada2fe7eead31-7d72b361662mr20832055137.1.1796151813535;
        Tue, 01 Dec 2026 11:03:33 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6dfc0b22sm38919229241.6.2026.12.01.11.03.32
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:03:33 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v12 1/6] Bluetooth: hci_event: Disconnect if the encryption key size is not valid
Date: Tue,  1 Dec 2026 14:03:20 -0500
Message-ID: <20261201190325.110874-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201190325.110874-1-luiz.dentz@gmail.com>
References: <20261201190325.110874-1-luiz.dentz@gmail.com>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

When the encryption key size can't be read, or is smaller than the
minimum, hci_conn_enc_key_size_set() clears the encryption flags,
downgrades the security level and notifies the upper layers with an
error, but unlike hci_change_encrypt() when the encryption fails it
doesn't disconnect the link.

The channels that were already established are not closed by the
upper layers for a status other than success, so they stay open over
a link that is not encrypted anymore.

Fix this by disconnecting the link with HCI_ERROR_AUTH_FAILURE, as
hci_change_encrypt() does, after notifying the upper layers.

Fixes: 04a342cc49a8 ("Bluetooth: Add more enc key size check")
Assisted-by: OpenCode:claude-fable-5.2
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 net/bluetooth/hci_event.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index a9b6a6ccaa03..7f86b71a3f80 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -782,6 +782,14 @@ static u8 hci_conn_enc_key_size_set(struct hci_dev *hdev, struct hci_conn *conn,
 
 	hci_encrypt_cfm(conn, status);
 
+	/* The link was reported as encrypted but it can't be used if the key
+	 * size couldn't be read or is too small, so disconnect it as
+	 * hci_change_encrypt() does when the encryption fails, now that the
+	 * upper layers have been notified so they can cleanup.
+	 */
+	if (status && conn->state == BT_CONNECTED)
+		hci_disconnect(conn, HCI_ERROR_AUTH_FAILURE);
+
 	/* mgmt_security_level_changed() only reports the change for
 	 * connections already announced to userspace (it checks
 	 * HCI_CONN_MGMT_CONNECTED itself); otherwise it is a no-op here and
-- 
2.56.1

