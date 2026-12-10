Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921431;
	b=wd287MJXGufo4fMsn6wunr8A3j/SJSyeVUom5fiNTv+OhIVgxA8dh9xGR2bJv6ooKcL6
	 OFusU48FoGeI9mmI5Z+OjJWUhRgyo3YDzaEd4+TdspJ44P2Ndh0YIsuwKcfuNTuoysaDM
	 HpsKEfCCYlCPUGbgpFfIjOT+oTlXOFmRZg9RlD6ycWWJWTcl+bGM2D3nh4XyzEBTf03u1
	 Mszjtzh5TrIncbkB3+rFNzDXh/HjjBmb80vF2cOtHjz1SHPCxm8v/8iZRHzI/sAGbO1yS
	 zBaLXdeyRdaAgULTvz7DkvWtux0tR8COYaRY+RbrPMmzLUeZm3Yjpcqwra4MOlCYncg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cdZaW+EythLx4YEnKm3dwHy4PgFIgF4yTIowY5u4VCU=;
	b=cJdtd75v5dct5uLpEvbrXGa/zt16vgAFskj1dLGgvPfqs52i2tJ6/bA1wMjkJjETTmcK
	 Vj/913H7BEQGUlnt4M1BJnAjcBtzXUNLEr8kUB6AFpD8OEojzmJCJXThIey861zjNIrea
	 wOKXoTmNovLN18bBwjfn0vMGr/zHZVZNp5oaZcXKAIAO6ciGafHPID01dafrU56v32vHD
	 GlIHl/RODMyQXj8ACDcasuxuIXvbdAArStkmRGkwRJrieBvXlkGzgE+FyY0qkDcVv0DQz
	 CH1pWD/9gcnT7Bb7Sjkr8542CDZQcU0qV6sWEOmG4QhzTakVMnshW6ghdKv/L5JcoSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V1Ljtu07;
	arc=none smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1217C606A687
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1217C606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V1Ljtu07
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-97ccbba8e86so236646241.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921430; x=1797526230; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cdZaW+EythLx4YEnKm3dwHy4PgFIgF4yTIowY5u4VCU=;
        b=V1Ljtu07t0vkggFnhDfsoA8eWfds4DxjQ7iH/jUa4iqAYhiq8I1CzfTDkig8OtIn6C
         DuPEuCHQURJXvMM6w3V6dHtHAj1gLD+3pcGilhT1al86U+XRSoFOECbrIrKLHo8Woqvy
         2PUnLhWbS9vB0Y364EZZkhZsVeHE8ftPK0hGlxQvv61RXwp1Ox6hqZV/YVXR7M2VtQfk
         kSPXDqZUGxXm507nLofp2hYOEn57+0715vRnwBtY8H4/QKZ3z1S15UJM3mDnzYEY8nKb
         et9iJ2aGt906C71kx+xhtPaTbX7x619YQ1ceGBYCpNPQySobItzMrL+c9xLtDxkxhcdF
         fiUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921430; x=1797526230;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cdZaW+EythLx4YEnKm3dwHy4PgFIgF4yTIowY5u4VCU=;
        b=m1nXcv/JjPaKW/fLRkGnWIVJ1D4igOSoXWZo2/N/6QKY85apaHxWDxAlvPU0YE+IXB
         96MQiirqrWY/uWW5ea4TdEQwZyPxa4F53wtBBmWt3OU/lIBoJoptXHnQUF3lDgpXvi2g
         DBqC4N4/BXkZ1mXZxcr5ZOKuGHTxcOdbSl4ffCPC4YUgtwXEoH1uYymVb5w5Si7bZEz9
         AbTXf78T+HMrO2OnLCb9Z7KqQaVgbPAxF33W23fY6lkd/ucudA+rpIE+bBpeLb1HAq2m
         eFhLDEWC2yZ89LtaPUhlswgUaxRqyczpTCSGdenJWUkQLDId+oMSdW+1RomSDQAeczTF
         Eyhw==
X-Gm-Message-State: AB4q+uHvI/6t4zc42kriUQ6QQXvyrHx4wD7MsWMH0wKfdnywpuNleGX5
	L1X5IsT3OhMJIRstTRCWZx16ZQtvVRX5d/hCqQ60L0fxC9ZjBTwTlT2Bf2/dUwj4
X-Gm-Gg: AZFdTZc3nFAasOlDbUZoNfhWvx2Szx7ijxSoTwDqVpJ7bohpKbhFeVKdYzET+Iqy90A
	0OjTaMTmNMSMYt+2A/z4ELghyL4AQyvWhkt1eE4lQ9UghIKW2VDUgpPUMNnApLUH0Bry9MGsgd/
	bo8FMIzDLHN3DWkv2mbkUb1hVN253wF5OZ3lDJcEqqQuof3VgUYYBkQH/0Wfe+bYk22ldAMlsUk
	KI1xS1FqS09cXsLXR2rfm/7ovbzxNpobLn1949DLCG4bzQJ2T4Q88H4zYjN7F1iZ/UD8qtQWHJW
	8ubbbV2snS8URQ5HIqmLLrj71CSdfKBefoRuwFVrK6Hs63sPgfwaD7+vNttLJyMD+WnPENhvDy0
	XZuqSRdmf11/yvra/2AP6DB922U/6f74H6E2vLUId53s9TRi70Iykk4nLK3+He/CHwa6qr1P3Aw
	HYz7HsTRh6U6xZgK+tn8hFZYCxcVdiaoaMIDSmalktaNa3EMD/5RsVn+OI1C3WhX2E+4VuWHpcx
	CD4IInHVdWBOWNCPgw6V3RKDlsbKVoiNvAxdTBI8vIK+SJew25SqnST0xz06glNUpudMvY5weZi
	SRzQClCfxelBaB+ddiGP4wPecRbZY3Ke2Ng+IcpCsuflsA46JV++mCEy6TmrS5iyCLWdHBfT9Kv
	ljq1/T02kens4Td/UNVFwnKdUT0/9j5Tlfd/Y0UG6uUyjK+I/cIiF53fl
X-Received: by 2002:a05:6122:3d04:b0:5f0:424b:dbef with SMTP id 71dfb90a1353d-5f05329ce44mr3305522e0c.8.1796921429909;
        Thu, 10 Dec 2026 08:50:29 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.29
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:29 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 17/39] bap: Synchronize again to a lost broadcast
Date: Thu, 10 Dec 2026 11:49:41 -0500
Message-ID: <20261210165003.3579200-18-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210165003.3579200-1-luiz.dentz@gmail.com>
References: <20261210165003.3579200-1-luiz.dentz@gmail.com>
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

Once every stream of a Broadcast Source found autonomously was gone with
its BIG, the session was left as it was, so the sink did not synchronize
to the Broadcast Source again when it came back, e.g. after its stack
restarted.

Synchronize to its periodic advertising again, as when it was first
found, forgetting the BASE of the lost broadcast.

Assisted-by: OpenCode:claude-opus-5.5
---
 profiles/audio/bap.c | 38 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/profiles/audio/bap.c b/profiles/audio/bap.c
index eff6217623c1..22a4d43fc4de 100644
--- a/profiles/audio/bap.c
+++ b/profiles/audio/bap.c
@@ -143,6 +143,7 @@ struct bap_data {
 	GIOChannel *listen_io;
 	bool pa_synced;
 	unsigned int pa_timer;
+	unsigned int resync_id;
 	unsigned int io_id;
 	unsigned int cig_update_id;
 	bool services_ready;
@@ -185,6 +186,9 @@ static void bap_data_free(struct bap_data *data)
 	if (data->pa_timer)
 		g_source_remove(data->pa_timer);
 
+	if (data->resync_id)
+		g_source_remove(data->resync_id);
+
 	if (data->listen_io) {
 		g_io_channel_shutdown(data->listen_io, TRUE, NULL);
 		g_io_channel_unref(data->listen_io);
@@ -3527,6 +3531,28 @@ static bool link_enabled(const void *data, const void *match_data)
 			bt_bap_stream_get_io(stream));
 }
 
+static gboolean bcast_resync(gpointer user_data)
+{
+	struct bap_data *data = user_data;
+
+	data->resync_id = 0;
+
+	/* Some streams were set up again meanwhile */
+	if (!queue_isempty(data->bcast_snks))
+		return FALSE;
+
+	DBG("Broadcast lost, synchronize again");
+
+	/* Forget the BASE of the broadcast that was lost, and look for it
+	 * again, as when the Broadcast Source was first found.
+	 */
+	pa_sync_release(data);
+	bt_bap_bis_remove(data->bap);
+	pa_sync(data);
+
+	return FALSE;
+}
+
 static void bap_state_bcast_sink(struct bt_bap_stream *stream,
 				uint8_t old_state, uint8_t new_state,
 				void *user_data)
@@ -3551,6 +3577,18 @@ static void bap_state_bcast_sink(struct bt_bap_stream *stream,
 		/* Release stream if idle */
 		if (setup)
 			setup_free(setup);
+
+		/* Once every stream of a Broadcast Source found autonomously
+		 * is gone with the BIG, synchronize to it again, as it may
+		 * come back.
+		 */
+		if (old_state != BT_BAP_STREAM_STATE_STREAMING ||
+				!queue_isempty(data->bcast_snks) ||
+				data->resync_id)
+			break;
+
+		if (btd_service_get_user_data(data->service) == data)
+			data->resync_id = g_idle_add(bcast_resync, data);
 		break;
 	case BT_BAP_STREAM_STATE_CONFIG:
 		if (!setup)
-- 
2.56.1

