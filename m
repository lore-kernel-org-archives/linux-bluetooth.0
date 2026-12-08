Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753871;
	b=t29C/pWq5v7nz7hYP/p9RZe4hPcGoCeHovu602g1r4/2Sv6o4jOHmaU5cmIlIT1RnR3M
	 ZOC5MAlFP/zqQEZUS2czRaLCP3VC5xWESNJCfzg1FibKO9y5dCdBiSJ6envB0yFiCQYKx
	 MaAStSpXYxmvUKYuRgY5dzPfRJuIHfKnzxtCd2RaLGyefFlZeBnFZSm+OToMgDRQPYE/0
	 6MtoJaMFkxl2YjWMXvK+2tE01blb/eRXorVt8mVtT6hcDuM+EWtRCkDKjh4mwA1LIJkC6
	 01LtA9Z7VNkUF3sOX9OwYxbfkHrMk0E7leUR38CPXFm0yGkvUTNdRnrdT9bG66SJPRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=HPoCmXHQECaoYrdJInMvTbSYjKzK0itRNjusXskPVgw=;
	b=ukEkz1wRyqq+9eh8mKdPNu+mYoTFY7MtOPltApKwsoMde9BGwFzPJ/gQtk32vnMCFP11
	 bCzSTXoiGXmNty1tZmjAoTrfyBfoK1fwI0Ug7K14ltQIcvQCweEAAKO+HlIwPzBfwimq1
	 RS6oWBeia2QstW02VJBkEXoll3Qaa793tRPL5gAXfAzsBHT9vOlyZftbofYSPCcEdvG15
	 DvcjD87Tjlln3Bj+87gLkBbZkp8+45IkOxLe1t+4hdKhWLLcxgWTPklGhbp1wt6saYZkp
	 20ErSq8VL5TjiYDUZcIpWFB1WZd1C4DhlfaUWEZBm9ngaNhGiV2FrdpwJuQ8Qan7ndA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oNnOmcXH;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D4F0606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 18:17:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D4F0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oNnOmcXH
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so44728a91.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 10:17:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753870; x=1797358670; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HPoCmXHQECaoYrdJInMvTbSYjKzK0itRNjusXskPVgw=;
        b=oNnOmcXHMqSrrjKwwJfj2tGEw+46J0u5iRzwzgV+d4/+UR8mGXn+XjVhytjJT/ZjrN
         /Q2o+2KNgDHCsH7F89B5AntoYCbST8TMHLDhHxbYQnzupNvgo0OUxFv/fwC8YtbAJHMm
         Yao5ckpu/VivuRaG/QMoh25oaQYsly611kBc4mJClw9+W147dO1L0nCPcxNo+9dGGw4c
         noAOuXsKwJj27HyDeIN9ma33puZ45uB8tBlUj09w40Joo4JKh4uOa5w24kCEDgMbDEBa
         hveEab9PFkx+iVVEbLMurkcgaxQTmcg3NAdiWQzxl9rD4S9TeYgKw8ImkGb4cfdwHM4H
         1m6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753870; x=1797358670;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HPoCmXHQECaoYrdJInMvTbSYjKzK0itRNjusXskPVgw=;
        b=2kb4n1abcUn3k4OYxIKAQDvRQAQt/xzPUiIYTQQr/qbWs7Vgz1nk9Zs+hpYDwsDmTt
         y2TuomXTvVQAd+Zzkd9yl6agkQlZMiTPplrT5uNdOsfiZ4SFjVO9qtwYkOa02Rv8Mv0m
         zfAV6eToJSoWO4gklbVL85lWIWb09vQ1y5ROp3uNEg+wNorHcoHId+2uLWB653NhU7W+
         GdFkcizo0VFkMpN61I1dqkcVovXafOPXqvRKNzICMCotUd7QpPFinNDg9Fh+I/pCveUj
         nycl2D8zNB9DYSKARjL3FtjxI3P86a7usMXuwQ3pMa/mZqoRooCIAmtQ/M+KtiuEFOW2
         FaTg==
X-Forwarded-Encrypted: i=1; AL+hErH+DFZEEV2Y5OfRb70VnhW1j077BP19jooy103hKftYk3z/3KiyP/kt88uaY++wj7JkVDwIxR996dlQajPZJLE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuY0Rf0ZiuUgSMEmO3GZxlqhSTRw13dnvpQriv1nImWVZv6v64
	sXEdg5hhroN4ZBvoJ/siWWQ87y8RXsL7SolCfZOECss6Is72jc5O2eg0NiO0AfD/
X-Gm-Gg: AZFdTZcrLc2Is5VYOqzRIbq0o5dvl9pkslND91cAC58+tEpAUzlmxDJRN1lZApoxtLk
	OKEwT8F/sLvF+HEPnIjooyS70vcjAgbF/pzzinwdB7gpY/6tBWgOiHf67XxU0mYeb+waN6SQ+9d
	UFz9K4ICkz9qK6+CEJUwlEMZC/hd/rXvIMjnEqQSPGX2uuOCKz4g4KbRbZktCWEJw6yGwxwA1gf
	0XgYmY+zojmadF59sYw8zETxs36iEYtNsW53eU27qitxjXGglx2dEsvUbvHhK3fih40iJZ79P5I
	G7KTYLjyYEH83K8JJwd8IAr8ouTXKUOvgJvgqEBA3JFFiM7YrM2Wg2nSTa5MQGvbLmdzzXsOlHX
	pK462V1N1oBAomK/BMIYsIbOuLwbi4AHYuyLNoLOM251w6oKwYfMTmoeBnbR58my6zcM2iQpjYa
	7ySpLZNhjVsNcoM9ZJHs+nUl/eSyMs8axtkTw31RD1x8iHBqMZqtjA+qBwDle96qg9Sy0ZnSP7j
	0Q+q3bhZR0SPzxQsK/zYeUYso1T5+abF/DIQuV/zlKuB7XjVKihYZnfBjYbacDB5UfzHMa0X3ej
	qgZrt2la5WoQ6gyuH/p9ywA+G0PDNAyP9Z4A0VEAWTPKQ9l7t68gL9/Xt1nbs0iNounflw==
X-Received: by 2002:a17:90b:2e51:b0:3b1:2810:dfd6 with SMTP id 98e67ed59e1d1-3b86f513db2mr401464a91.64.1796753870259;
        Tue, 08 Dec 2026 10:17:50 -0800 (PST)
Received: from G7XWH7K1F3.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd047b1sm5581026a91.2.2026.12.08.10.17.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 10:17:49 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Johan Hedberg <johan.hedberg@gmail.com>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] Bluetooth: Fix BR/EDR link key PIN length handling
Date: Wed,  9 Dec 2026 02:17:30 +0800
Message-ID: <20261208181730.77042-1-enderaoelyther@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CABBYNZL4qvtvKar58cCW-R4FbR+uf-6pc2pQ61XqxHTMoACV8g@mail.gmail.com>
References: <20261208151606.62341-1-enderaoelyther@gmail.com> <CABBYNZL4qvtvKar58cCW-R4FbR+uf-6pc2pQ61XqxHTMoACV8g@mail.gmail.com>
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

Sashiko is right. After unpairing while the connection is active,
`old_key_type` is taken from the live connection and is still
`HCI_LK_COMBINATION`, so the quirk for an unknown key type does not
apply. I'll draft a v2 and send it after 24 hours.

Thanks,
Zhao
