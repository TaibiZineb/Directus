--
-- PostgreSQL database dump
--

\restrict WZSdvXmh9CHdcZfFU5DNHLpMO4hTVJTOogkbDaL2T5KlcHdIQtOeDxxymyMGeM3

-- Dumped from database version 17.10
-- Dumped by pg_dump version 17.10

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: city; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.city (
    id integer NOT NULL,
    name character varying(255)
);


ALTER TABLE public.city OWNER TO postgres;

--
-- Name: city_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.city_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.city_id_seq OWNER TO postgres;

--
-- Name: city_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.city_id_seq OWNED BY public.city.id;


--
-- Name: directus_access; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.directus_access (
    id uuid NOT NULL,
    role uuid,
    "user" uuid,
    policy uuid NOT NULL,
    sort integer
);


ALTER TABLE public.directus_access OWNER TO postgres;

--
-- Name: directus_activity; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.directus_activity (
    id integer NOT NULL,
    action character varying(45) NOT NULL,
    "user" uuid,
    "timestamp" timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    ip character varying(50),
    user_agent text,
    collection character varying(64) NOT NULL,
    item character varying(255) NOT NULL,
    origin character varying(255)
);


ALTER TABLE public.directus_activity OWNER TO postgres;

--
-- Name: directus_activity_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.directus_activity_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.directus_activity_id_seq OWNER TO postgres;

--
-- Name: directus_activity_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.directus_activity_id_seq OWNED BY public.directus_activity.id;


--
-- Name: directus_collections; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.directus_collections (
    collection character varying(64) NOT NULL,
    icon character varying(64),
    note text,
    display_template character varying(255),
    hidden boolean DEFAULT false NOT NULL,
    singleton boolean DEFAULT false NOT NULL,
    translations json,
    archive_field character varying(64),
    archive_app_filter boolean DEFAULT true NOT NULL,
    archive_value character varying(255),
    unarchive_value character varying(255),
    sort_field character varying(64),
    accountability character varying(255) DEFAULT 'all'::character varying,
    color character varying(255),
    item_duplication_fields json,
    sort integer,
    "group" character varying(64),
    collapse character varying(255) DEFAULT 'open'::character varying NOT NULL,
    preview_url character varying(255),
    versioning boolean DEFAULT false NOT NULL,
    status character varying(255) DEFAULT 'active'::character varying NOT NULL,
    autosave_revision_interval real
);


ALTER TABLE public.directus_collections OWNER TO postgres;

--
-- Name: directus_comments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.directus_comments (
    id uuid NOT NULL,
    collection character varying(64) NOT NULL,
    item character varying(255) NOT NULL,
    comment text NOT NULL,
    date_created timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    date_updated timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    user_created uuid,
    user_updated uuid
);


ALTER TABLE public.directus_comments OWNER TO postgres;

--
-- Name: directus_dashboards; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.directus_dashboards (
    id uuid NOT NULL,
    name character varying(255) NOT NULL,
    icon character varying(64) DEFAULT 'dashboard'::character varying NOT NULL,
    note text,
    date_created timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    user_created uuid,
    color character varying(255)
);


ALTER TABLE public.directus_dashboards OWNER TO postgres;

--
-- Name: directus_deployment_projects; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.directus_deployment_projects (
    id uuid NOT NULL,
    deployment uuid NOT NULL,
    external_id character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    date_created timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    user_created uuid,
    url character varying(255),
    framework character varying(255),
    deployable boolean DEFAULT true NOT NULL
);


ALTER TABLE public.directus_deployment_projects OWNER TO postgres;

--
-- Name: directus_deployment_runs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.directus_deployment_runs (
    id uuid NOT NULL,
    project uuid NOT NULL,
    external_id character varying(255) NOT NULL,
    target character varying(255) NOT NULL,
    date_created timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    user_created uuid,
    status character varying(255),
    url character varying(255),
    started_at timestamp with time zone,
    completed_at timestamp with time zone
);


ALTER TABLE public.directus_deployment_runs OWNER TO postgres;

--
-- Name: directus_deployments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.directus_deployments (
    id uuid NOT NULL,
    provider character varying(255) NOT NULL,
    credentials text,
    options text,
    date_created timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    user_created uuid,
    webhook_ids json,
    webhook_secret character varying(255),
    last_synced_at timestamp with time zone
);


ALTER TABLE public.directus_deployments OWNER TO postgres;

--
-- Name: directus_extensions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.directus_extensions (
    enabled boolean DEFAULT true NOT NULL,
    id uuid NOT NULL,
    folder character varying(255) NOT NULL,
    source character varying(255) NOT NULL,
    bundle uuid
);


ALTER TABLE public.directus_extensions OWNER TO postgres;

--
-- Name: directus_fields; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.directus_fields (
    id integer NOT NULL,
    collection character varying(64) NOT NULL,
    field character varying(64) NOT NULL,
    special character varying(64),
    interface character varying(64),
    options json,
    display character varying(64),
    display_options json,
    readonly boolean DEFAULT false NOT NULL,
    hidden boolean DEFAULT false NOT NULL,
    sort integer,
    width character varying(30) DEFAULT 'full'::character varying,
    translations json,
    note text,
    conditions json,
    required boolean DEFAULT false,
    "group" character varying(64),
    validation json,
    validation_message text,
    searchable boolean DEFAULT true NOT NULL
);


ALTER TABLE public.directus_fields OWNER TO postgres;

--
-- Name: directus_fields_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.directus_fields_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.directus_fields_id_seq OWNER TO postgres;

--
-- Name: directus_fields_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.directus_fields_id_seq OWNED BY public.directus_fields.id;


--
-- Name: directus_files; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.directus_files (
    id uuid NOT NULL,
    storage character varying(255) NOT NULL,
    filename_disk character varying(255),
    filename_download character varying(255) NOT NULL,
    title character varying(255),
    type character varying(255),
    folder uuid,
    uploaded_by uuid,
    created_on timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    modified_by uuid,
    modified_on timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    charset character varying(50),
    filesize bigint,
    width integer,
    height integer,
    duration integer,
    embed character varying(200),
    description text,
    location text,
    tags text,
    metadata json,
    focal_point_x integer,
    focal_point_y integer,
    tus_id character varying(64),
    tus_data json,
    uploaded_on timestamp with time zone
);


ALTER TABLE public.directus_files OWNER TO postgres;

--
-- Name: directus_flows; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.directus_flows (
    id uuid NOT NULL,
    name character varying(255) NOT NULL,
    icon character varying(64),
    color character varying(255),
    description text,
    status character varying(255) DEFAULT 'active'::character varying NOT NULL,
    trigger character varying(255),
    accountability character varying(255) DEFAULT 'all'::character varying,
    options json,
    operation uuid,
    date_created timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    user_created uuid
);


ALTER TABLE public.directus_flows OWNER TO postgres;

--
-- Name: directus_folders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.directus_folders (
    id uuid NOT NULL,
    name character varying(255) NOT NULL,
    parent uuid
);


ALTER TABLE public.directus_folders OWNER TO postgres;

--
-- Name: directus_migrations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.directus_migrations (
    version character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    "timestamp" timestamp with time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.directus_migrations OWNER TO postgres;

--
-- Name: directus_notifications; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.directus_notifications (
    id integer NOT NULL,
    "timestamp" timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    status character varying(255) DEFAULT 'inbox'::character varying,
    recipient uuid NOT NULL,
    sender uuid,
    subject character varying(255) NOT NULL,
    message text,
    collection character varying(64),
    item character varying(255)
);


ALTER TABLE public.directus_notifications OWNER TO postgres;

--
-- Name: directus_notifications_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.directus_notifications_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.directus_notifications_id_seq OWNER TO postgres;

--
-- Name: directus_notifications_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.directus_notifications_id_seq OWNED BY public.directus_notifications.id;


--
-- Name: directus_oauth_clients; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.directus_oauth_clients (
    client_id character varying(255) NOT NULL,
    client_name character varying(200) NOT NULL,
    redirect_uris json NOT NULL,
    grant_types json NOT NULL,
    token_endpoint_auth_method character varying(255) DEFAULT 'none'::character varying NOT NULL,
    client_secret_hash character varying(64),
    registration_type character varying(10) DEFAULT 'dcr'::character varying NOT NULL,
    client_uri text,
    logo_uri text,
    tos_uri text,
    policy_uri text,
    metadata_fetched_at timestamp with time zone,
    metadata_expires_at timestamp with time zone,
    metadata_etag character varying(255),
    date_created timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.directus_oauth_clients OWNER TO postgres;

--
-- Name: directus_oauth_codes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.directus_oauth_codes (
    id uuid NOT NULL,
    code_hash character varying(64) NOT NULL,
    client character varying(255) NOT NULL,
    "user" uuid NOT NULL,
    redirect_uri character varying(255) NOT NULL,
    resource character varying(255) NOT NULL,
    code_challenge character varying(128) NOT NULL,
    code_challenge_method character varying(10) NOT NULL,
    scope character varying(255),
    expires_at timestamp with time zone NOT NULL,
    used_at timestamp with time zone
);


ALTER TABLE public.directus_oauth_codes OWNER TO postgres;

--
-- Name: directus_oauth_consents; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.directus_oauth_consents (
    id uuid NOT NULL,
    "user" uuid NOT NULL,
    client character varying(255) NOT NULL,
    redirect_uri character varying(255) NOT NULL,
    scope character varying(255),
    date_created timestamp with time zone NOT NULL,
    date_updated timestamp with time zone NOT NULL
);


ALTER TABLE public.directus_oauth_consents OWNER TO postgres;

--
-- Name: directus_oauth_tokens; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.directus_oauth_tokens (
    id uuid NOT NULL,
    client character varying(255) NOT NULL,
    "user" uuid NOT NULL,
    session character varying(64) NOT NULL,
    previous_session character varying(64),
    resource character varying(255) NOT NULL,
    code_hash character varying(64) NOT NULL,
    scope character varying(255),
    expires_at timestamp with time zone NOT NULL,
    date_created timestamp with time zone NOT NULL
);


ALTER TABLE public.directus_oauth_tokens OWNER TO postgres;

--
-- Name: directus_operations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.directus_operations (
    id uuid NOT NULL,
    name character varying(255),
    key character varying(255) NOT NULL,
    type character varying(255) NOT NULL,
    position_x integer NOT NULL,
    position_y integer NOT NULL,
    options json,
    resolve uuid,
    reject uuid,
    flow uuid NOT NULL,
    date_created timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    user_created uuid
);


ALTER TABLE public.directus_operations OWNER TO postgres;

--
-- Name: directus_panels; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.directus_panels (
    id uuid NOT NULL,
    dashboard uuid NOT NULL,
    name character varying(255),
    icon character varying(64) DEFAULT NULL::character varying,
    color character varying(10),
    show_header boolean DEFAULT false NOT NULL,
    note text,
    type character varying(255) NOT NULL,
    position_x integer NOT NULL,
    position_y integer NOT NULL,
    width integer NOT NULL,
    height integer NOT NULL,
    options json,
    date_created timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    user_created uuid
);


ALTER TABLE public.directus_panels OWNER TO postgres;

--
-- Name: directus_permissions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.directus_permissions (
    id integer NOT NULL,
    collection character varying(64) NOT NULL,
    action character varying(10) NOT NULL,
    permissions json,
    validation json,
    presets json,
    fields text,
    policy uuid NOT NULL
);


ALTER TABLE public.directus_permissions OWNER TO postgres;

--
-- Name: directus_permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.directus_permissions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.directus_permissions_id_seq OWNER TO postgres;

--
-- Name: directus_permissions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.directus_permissions_id_seq OWNED BY public.directus_permissions.id;


--
-- Name: directus_policies; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.directus_policies (
    id uuid NOT NULL,
    name character varying(100) NOT NULL,
    icon character varying(64) DEFAULT 'badge'::character varying NOT NULL,
    description text,
    ip_access text,
    enforce_tfa boolean DEFAULT false NOT NULL,
    admin_access boolean DEFAULT false NOT NULL,
    app_access boolean DEFAULT false NOT NULL
);


ALTER TABLE public.directus_policies OWNER TO postgres;

--
-- Name: directus_presets; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.directus_presets (
    id integer NOT NULL,
    bookmark character varying(255),
    "user" uuid,
    role uuid,
    collection character varying(64),
    search character varying(100),
    layout character varying(100) DEFAULT 'tabular'::character varying,
    layout_query json,
    layout_options json,
    refresh_interval integer,
    filter json,
    icon character varying(64) DEFAULT 'bookmark'::character varying,
    color character varying(255)
);


ALTER TABLE public.directus_presets OWNER TO postgres;

--
-- Name: directus_presets_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.directus_presets_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.directus_presets_id_seq OWNER TO postgres;

--
-- Name: directus_presets_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.directus_presets_id_seq OWNED BY public.directus_presets.id;


--
-- Name: directus_relations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.directus_relations (
    id integer NOT NULL,
    many_collection character varying(64) NOT NULL,
    many_field character varying(64) NOT NULL,
    one_collection character varying(64),
    one_field character varying(64),
    one_collection_field character varying(64),
    one_allowed_collections text,
    junction_field character varying(64),
    sort_field character varying(64),
    one_deselect_action character varying(255) DEFAULT 'nullify'::character varying NOT NULL
);


ALTER TABLE public.directus_relations OWNER TO postgres;

--
-- Name: directus_relations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.directus_relations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.directus_relations_id_seq OWNER TO postgres;

--
-- Name: directus_relations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.directus_relations_id_seq OWNED BY public.directus_relations.id;


--
-- Name: directus_revisions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.directus_revisions (
    id integer NOT NULL,
    activity integer NOT NULL,
    collection character varying(64) NOT NULL,
    item character varying(255) NOT NULL,
    data json,
    delta json,
    parent integer,
    version uuid
);


ALTER TABLE public.directus_revisions OWNER TO postgres;

--
-- Name: directus_revisions_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.directus_revisions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.directus_revisions_id_seq OWNER TO postgres;

--
-- Name: directus_revisions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.directus_revisions_id_seq OWNED BY public.directus_revisions.id;


--
-- Name: directus_roles; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.directus_roles (
    id uuid NOT NULL,
    name character varying(100) NOT NULL,
    icon character varying(64) DEFAULT 'supervised_user_circle'::character varying NOT NULL,
    description text,
    parent uuid
);


ALTER TABLE public.directus_roles OWNER TO postgres;

--
-- Name: directus_sessions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.directus_sessions (
    token character varying(64) NOT NULL,
    "user" uuid,
    expires timestamp with time zone NOT NULL,
    ip character varying(255),
    user_agent text,
    share uuid,
    origin character varying(255),
    next_token character varying(64),
    oauth_client character varying(255)
);


ALTER TABLE public.directus_sessions OWNER TO postgres;

--
-- Name: directus_settings; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.directus_settings (
    id integer NOT NULL,
    project_name character varying(100) DEFAULT 'Directus'::character varying NOT NULL,
    project_url character varying(255),
    project_color character varying(255) DEFAULT '#6644FF'::character varying NOT NULL,
    project_logo uuid,
    public_foreground uuid,
    public_background uuid,
    public_note text,
    auth_login_attempts integer DEFAULT 25,
    auth_password_policy character varying(100),
    storage_asset_transform character varying(7) DEFAULT 'all'::character varying,
    storage_asset_presets json,
    custom_css text,
    storage_default_folder uuid,
    basemaps json,
    mapbox_key character varying(255),
    module_bar json,
    project_descriptor character varying(100),
    default_language character varying(255) DEFAULT 'en-US'::character varying NOT NULL,
    custom_aspect_ratios json,
    public_favicon uuid,
    default_appearance character varying(255) DEFAULT 'auto'::character varying NOT NULL,
    default_theme_light character varying(255),
    theme_light_overrides json,
    default_theme_dark character varying(255),
    theme_dark_overrides json,
    report_error_url character varying(255),
    report_bug_url character varying(255),
    report_feature_url character varying(255),
    public_registration boolean DEFAULT false NOT NULL,
    public_registration_verify_email boolean DEFAULT true NOT NULL,
    public_registration_role uuid,
    public_registration_email_filter json,
    visual_editor_urls json,
    project_id uuid,
    mcp_enabled boolean DEFAULT false NOT NULL,
    mcp_allow_deletes boolean DEFAULT false NOT NULL,
    mcp_prompts_collection character varying(255) DEFAULT NULL::character varying,
    mcp_system_prompt_enabled boolean DEFAULT true NOT NULL,
    mcp_system_prompt text,
    project_owner character varying(255),
    project_usage character varying(255),
    org_name character varying(255),
    product_updates boolean,
    project_status character varying(255),
    ai_openai_api_key text,
    ai_anthropic_api_key text,
    ai_system_prompt text,
    ai_google_api_key text,
    ai_openai_compatible_api_key text,
    ai_openai_compatible_base_url text,
    ai_openai_compatible_name text,
    ai_openai_compatible_models json,
    ai_openai_compatible_headers json,
    ai_openai_allowed_models json,
    ai_anthropic_allowed_models json,
    ai_google_allowed_models json,
    collaborative_editing_enabled boolean DEFAULT false NOT NULL,
    ai_translation_default_model text,
    ai_translation_glossary json,
    ai_translation_style_guide text,
    license_key character varying(255) DEFAULT NULL::character varying,
    license_token text,
    mcp_oauth_enabled boolean DEFAULT false NOT NULL,
    mcp_oauth_dcr_enabled boolean DEFAULT false NOT NULL,
    mcp_oauth_cimd_enabled boolean DEFAULT false NOT NULL,
    default_save_action character varying(255) DEFAULT 'save-and-quit'::character varying NOT NULL
);


ALTER TABLE public.directus_settings OWNER TO postgres;

--
-- Name: directus_settings_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.directus_settings_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.directus_settings_id_seq OWNER TO postgres;

--
-- Name: directus_settings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.directus_settings_id_seq OWNED BY public.directus_settings.id;


--
-- Name: directus_shares; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.directus_shares (
    id uuid NOT NULL,
    name character varying(255),
    collection character varying(64) NOT NULL,
    item character varying(255) NOT NULL,
    role uuid,
    password character varying(255),
    user_created uuid,
    date_created timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    date_start timestamp with time zone,
    date_end timestamp with time zone,
    times_used integer DEFAULT 0,
    max_uses integer
);


ALTER TABLE public.directus_shares OWNER TO postgres;

--
-- Name: directus_translations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.directus_translations (
    id uuid NOT NULL,
    language character varying(255) NOT NULL,
    key character varying(255) NOT NULL,
    value text NOT NULL
);


ALTER TABLE public.directus_translations OWNER TO postgres;

--
-- Name: directus_users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.directus_users (
    id uuid NOT NULL,
    first_name character varying(50),
    last_name character varying(50),
    email character varying(128),
    password character varying(255),
    location character varying(255),
    title character varying(50),
    description text,
    tags json,
    avatar uuid,
    language character varying(255) DEFAULT NULL::character varying,
    tfa_secret character varying(255),
    status character varying(16) DEFAULT 'active'::character varying NOT NULL,
    role uuid,
    token character varying(255),
    last_access timestamp with time zone,
    last_page character varying(255),
    provider character varying(128) DEFAULT 'default'::character varying NOT NULL,
    external_identifier character varying(255),
    auth_data json,
    email_notifications boolean DEFAULT true,
    appearance character varying(255),
    theme_dark character varying(255),
    theme_light character varying(255),
    theme_light_overrides json,
    theme_dark_overrides json,
    text_direction character varying(255) DEFAULT 'auto'::character varying NOT NULL
);


ALTER TABLE public.directus_users OWNER TO postgres;

--
-- Name: directus_versions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.directus_versions (
    id uuid NOT NULL,
    key character varying(64) NOT NULL,
    name character varying(255),
    collection character varying(64) NOT NULL,
    item character varying(255),
    hash character varying(255),
    date_created timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    date_updated timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    user_created uuid,
    user_updated uuid,
    delta json
);


ALTER TABLE public.directus_versions OWNER TO postgres;

--
-- Name: product; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.product (
    id integer NOT NULL,
    archived boolean DEFAULT false NOT NULL,
    user_created uuid,
    date_created timestamp with time zone,
    date_updated timestamp with time zone,
    title character varying(255),
    price integer,
    rooms integer,
    bedrooms integer,
    thumbnail uuid,
    city integer,
    "position" character varying(255)
);


ALTER TABLE public.product OWNER TO postgres;

--
-- Name: product_files; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.product_files (
    id integer NOT NULL,
    product_id integer,
    directus_files_id uuid
);


ALTER TABLE public.product_files OWNER TO postgres;

--
-- Name: product_files_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.product_files_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.product_files_id_seq OWNER TO postgres;

--
-- Name: product_files_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.product_files_id_seq OWNED BY public.product_files.id;


--
-- Name: product_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.product_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.product_id_seq OWNER TO postgres;

--
-- Name: product_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.product_id_seq OWNED BY public.product.id;


--
-- Name: product_tag; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.product_tag (
    id integer NOT NULL,
    product_id integer,
    tag_id integer
);


ALTER TABLE public.product_tag OWNER TO postgres;

--
-- Name: product_tag_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.product_tag_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.product_tag_id_seq OWNER TO postgres;

--
-- Name: product_tag_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.product_tag_id_seq OWNED BY public.product_tag.id;


--
-- Name: tag; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tag (
    id integer NOT NULL,
    name character varying(255)
);


ALTER TABLE public.tag OWNER TO postgres;

--
-- Name: tag_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tag_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tag_id_seq OWNER TO postgres;

--
-- Name: tag_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tag_id_seq OWNED BY public.tag.id;


--
-- Name: city id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.city ALTER COLUMN id SET DEFAULT nextval('public.city_id_seq'::regclass);


--
-- Name: directus_activity id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_activity ALTER COLUMN id SET DEFAULT nextval('public.directus_activity_id_seq'::regclass);


--
-- Name: directus_fields id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_fields ALTER COLUMN id SET DEFAULT nextval('public.directus_fields_id_seq'::regclass);


--
-- Name: directus_notifications id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_notifications ALTER COLUMN id SET DEFAULT nextval('public.directus_notifications_id_seq'::regclass);


--
-- Name: directus_permissions id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_permissions ALTER COLUMN id SET DEFAULT nextval('public.directus_permissions_id_seq'::regclass);


--
-- Name: directus_presets id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_presets ALTER COLUMN id SET DEFAULT nextval('public.directus_presets_id_seq'::regclass);


--
-- Name: directus_relations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_relations ALTER COLUMN id SET DEFAULT nextval('public.directus_relations_id_seq'::regclass);


--
-- Name: directus_revisions id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_revisions ALTER COLUMN id SET DEFAULT nextval('public.directus_revisions_id_seq'::regclass);


--
-- Name: directus_settings id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_settings ALTER COLUMN id SET DEFAULT nextval('public.directus_settings_id_seq'::regclass);


--
-- Name: product id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product ALTER COLUMN id SET DEFAULT nextval('public.product_id_seq'::regclass);


--
-- Name: product_files id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_files ALTER COLUMN id SET DEFAULT nextval('public.product_files_id_seq'::regclass);


--
-- Name: product_tag id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_tag ALTER COLUMN id SET DEFAULT nextval('public.product_tag_id_seq'::regclass);


--
-- Name: tag id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tag ALTER COLUMN id SET DEFAULT nextval('public.tag_id_seq'::regclass);


--
-- Data for Name: city; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.city (id, name) FROM stdin;
1	Montpellier 
2	Toulouse
\.


--
-- Data for Name: directus_access; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.directus_access (id, role, "user", policy, sort) FROM stdin;
f6e904b7-00d5-4689-9b1c-d9b7c6a7b212	\N	\N	abf8a154-5b1c-4a46-ac9c-7300570f4f17	1
9f90a25e-67b9-4bde-a25d-79163b9c77ec	a11fb84a-901c-4666-9c5e-4d41eb3bee99	\N	770e83c5-81bf-4311-b8c6-f3d2d1244371	\N
\.


--
-- Data for Name: directus_activity; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.directus_activity (id, action, "user", "timestamp", ip, user_agent, collection, item, origin) FROM stdin;
1	login	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-05 20:50:48.39+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_users	bfcf8078-f00f-464c-a441-ab26a99369de	http://localhost:8055
2	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 09:48:46.261+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_fields	1	http://localhost:8055
3	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 09:48:46.405+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_fields	2	http://localhost:8055
4	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 09:48:46.429+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_fields	3	http://localhost:8055
5	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 09:48:46.45+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_fields	4	http://localhost:8055
6	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 09:48:46.465+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_fields	5	http://localhost:8055
7	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 09:48:46.484+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_collections	product	http://localhost:8055
8	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 09:49:46.571+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_fields	6	http://localhost:8055
9	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 09:50:36.046+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_fields	7	http://localhost:8055
10	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 09:51:28.99+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_fields	8	http://localhost:8055
11	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 09:52:16.973+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_fields	9	http://localhost:8055
12	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 09:54:03.586+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_fields	10	http://localhost:8055
13	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 09:54:38.6+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_fields	11	http://localhost:8055
14	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 09:54:38.816+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_fields	12	http://localhost:8055
15	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 09:54:38.831+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_collections	product_files	http://localhost:8055
16	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 09:54:39.126+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_fields	13	http://localhost:8055
17	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 09:54:39.457+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_fields	14	http://localhost:8055
18	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 09:57:38.919+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_files	c3514311-a89d-4009-a106-480e168e5b2d	http://localhost:8055
19	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 09:58:10.242+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_files	e4cc031d-adc8-492f-81c4-a0a38a35bd0f	http://localhost:8055
20	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 09:58:30.141+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_files	c6b5b3ae-622d-44cb-89d6-a591ce495d70	http://localhost:8055
21	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 09:58:37.266+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_files	26b65645-6bbe-41bc-a903-fe0e5fe22c19	http://localhost:8055
22	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 09:58:40.744+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	product_files	1	http://localhost:8055
23	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 09:58:40.759+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	product_files	2	http://localhost:8055
24	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 09:58:40.772+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	product_files	3	http://localhost:8055
25	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 09:58:40.782+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	product	1	http://localhost:8055
26	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 10:02:23.563+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_fields	15	http://localhost:8055
27	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 10:02:23.573+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_collections	city	http://localhost:8055
28	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 10:02:58.675+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_fields	16	http://localhost:8055
29	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 10:05:20.286+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_fields	17	http://localhost:8055
30	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 10:06:33.465+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	city	1	http://localhost:8055
31	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 10:06:45.985+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	city	2	http://localhost:8055
32	update	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 10:08:25.452+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	product	1	http://localhost:8055
33	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 10:08:54.952+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_fields	18	http://localhost:8055
34	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 10:08:54.972+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_collections	tag	http://localhost:8055
35	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 10:09:12.154+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_fields	19	http://localhost:8055
36	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 10:11:25.788+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_fields	20	http://localhost:8055
37	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 10:11:26.088+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_fields	21	http://localhost:8055
38	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 10:11:26.102+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_collections	product_tag	http://localhost:8055
39	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 10:11:26.264+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_fields	22	http://localhost:8055
40	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 10:11:26.511+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_fields	23	http://localhost:8055
41	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 10:16:53.453+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_fields	24	http://localhost:8055
42	update	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 10:20:24.406+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_collections	tag	http://localhost:8055
43	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 10:21:49.301+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	tag	1	http://localhost:8055
44	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 10:22:10.359+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	tag	2	http://localhost:8055
45	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 10:25:35.237+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	product_tag	1	http://localhost:8055
46	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 10:25:35.255+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	product_tag	2	http://localhost:8055
47	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 10:25:35.273+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	tag	3	http://localhost:8055
48	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 10:25:35.286+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	product_tag	3	http://localhost:8055
49	update	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 10:25:35.304+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	product	1	http://localhost:8055
50	update	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 10:26:25.791+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_fields	7	http://localhost:8055
51	update	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 10:26:29.221+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_fields	8	http://localhost:8055
52	update	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 10:26:40.704+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_fields	9	http://localhost:8055
53	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 11:57:48.959+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_permissions	1	http://localhost:8055
54	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 11:57:48.972+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_permissions	2	http://localhost:8055
55	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 11:57:48.98+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_permissions	3	http://localhost:8055
56	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 11:57:48.989+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_permissions	4	http://localhost:8055
57	create	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 11:57:48.996+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_permissions	5	http://localhost:8055
58	update	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 11:57:49.004+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_policies	abf8a154-5b1c-4a46-ac9c-7300570f4f17	http://localhost:8055
59	update	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 11:59:08.844+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_permissions	1	http://localhost:8055
60	update	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 11:59:08.857+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_permissions	2	http://localhost:8055
61	update	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 11:59:08.869+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_permissions	3	http://localhost:8055
62	update	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 11:59:08.881+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_permissions	4	http://localhost:8055
63	update	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 11:59:08.892+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_permissions	5	http://localhost:8055
64	update	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 11:59:08.903+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_policies	abf8a154-5b1c-4a46-ac9c-7300570f4f17	http://localhost:8055
65	update	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 12:02:43.382+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_users	bfcf8078-f00f-464c-a441-ab26a99369de	http://localhost:8055
66	update	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 12:02:57.206+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_users	bfcf8078-f00f-464c-a441-ab26a99369de	http://localhost:8055
67	update	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 12:03:31.798+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	directus_users	bfcf8078-f00f-464c-a441-ab26a99369de	http://localhost:8055
68	login	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-10 12:32:31.069+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36	directus_users	bfcf8078-f00f-464c-a441-ab26a99369de	http://localhost:8055
69	update	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-10 14:00:18.057+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36	directus_settings	1	http://localhost:8055
70	login	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-10 17:54:22.335+01	172.20.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36	directus_users	bfcf8078-f00f-464c-a441-ab26a99369de	http://localhost:8055
71	create	\N	2026-08-10 18:19:45.106+01	172.20.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36	product	6	http://localhost:4200
72	delete	\N	2026-08-10 18:19:56.859+01	172.20.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36	product	5	http://localhost:4200
73	create	\N	2026-08-10 18:28:47.203+01	172.20.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36	product	7	http://localhost:4200
74	delete	\N	2026-08-10 18:28:53.254+01	172.20.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36	product	7	http://localhost:4200
75	login	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-12 10:54:50.095+01	172.20.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36	directus_users	bfcf8078-f00f-464c-a441-ab26a99369de	http://localhost:8055
76	create	\N	2026-08-12 11:01:26.4+01	172.20.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36	product	8	http://localhost:4200
77	update	\N	2026-08-12 12:04:57.016+01	172.20.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36	product	8	http://localhost:4200
78	update	\N	2026-08-12 12:09:13.715+01	172.20.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36	product	6	http://localhost:4200
79	delete	\N	2026-08-12 12:09:37.522+01	172.20.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36	product	6	http://localhost:4200
\.


--
-- Data for Name: directus_collections; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.directus_collections (collection, icon, note, display_template, hidden, singleton, translations, archive_field, archive_app_filter, archive_value, unarchive_value, sort_field, accountability, color, item_duplication_fields, sort, "group", collapse, preview_url, versioning, status, autosave_revision_interval) FROM stdin;
product	\N	\N	\N	f	f	\N	archived	t	true	false	\N	all	\N	\N	\N	\N	open	\N	f	active	\N
product_files	import_export	\N	\N	t	f	\N	\N	t	\N	\N	\N	all	\N	\N	\N	\N	open	\N	f	active	\N
city	\N	\N	\N	f	f	\N	\N	t	\N	\N	\N	all	\N	\N	\N	\N	open	\N	f	active	\N
product_tag	import_export	\N	\N	t	f	\N	\N	t	\N	\N	\N	all	\N	\N	\N	\N	open	\N	f	active	\N
tag	\N	\N	{{name}}	f	f	\N	\N	t	\N	\N	\N	all	\N	\N	\N	\N	open	\N	f	active	\N
\.


--
-- Data for Name: directus_comments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.directus_comments (id, collection, item, comment, date_created, date_updated, user_created, user_updated) FROM stdin;
\.


--
-- Data for Name: directus_dashboards; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.directus_dashboards (id, name, icon, note, date_created, user_created, color) FROM stdin;
\.


--
-- Data for Name: directus_deployment_projects; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.directus_deployment_projects (id, deployment, external_id, name, date_created, user_created, url, framework, deployable) FROM stdin;
\.


--
-- Data for Name: directus_deployment_runs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.directus_deployment_runs (id, project, external_id, target, date_created, user_created, status, url, started_at, completed_at) FROM stdin;
\.


--
-- Data for Name: directus_deployments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.directus_deployments (id, provider, credentials, options, date_created, user_created, webhook_ids, webhook_secret, last_synced_at) FROM stdin;
\.


--
-- Data for Name: directus_extensions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.directus_extensions (enabled, id, folder, source, bundle) FROM stdin;
\.


--
-- Data for Name: directus_fields; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.directus_fields (id, collection, field, special, interface, options, display, display_options, readonly, hidden, sort, width, translations, note, conditions, required, "group", validation, validation_message, searchable) FROM stdin;
1	product	id	\N	input	\N	\N	\N	t	t	1	full	\N	\N	\N	f	\N	\N	\N	t
2	product	archived	cast-boolean	boolean	\N	boolean	{"iconOn":"archive","colorOn":"var(--theme--foreground-subdued)","labelOn":"$t:archived","iconOff":"unarchive","colorOff":"transparent","labelOff":"$t:not_archived"}	f	f	2	full	\N	\N	\N	f	\N	\N	\N	t
3	product	user_created	user-created	select-dropdown-m2o	{"template":"{{avatar}} {{first_name}} {{last_name}}"}	user	\N	t	t	3	half	\N	\N	\N	f	\N	\N	\N	t
4	product	date_created	date-created	datetime	\N	datetime	{"relative":true}	t	t	4	half	\N	\N	\N	f	\N	\N	\N	t
5	product	date_updated	date-updated	datetime	\N	datetime	{"relative":true}	t	t	5	half	\N	\N	\N	f	\N	\N	\N	t
6	product	title	\N	input	\N	\N	\N	f	f	6	full	\N	\N	\N	f	\N	\N	\N	t
10	product	thumbnail	file	file-image	\N	\N	\N	f	f	10	full	\N	\N	\N	f	\N	\N	\N	t
11	product	images	files	files	\N	\N	\N	f	f	11	full	\N	\N	\N	f	\N	\N	\N	t
12	product_files	id	\N	\N	\N	\N	\N	f	t	1	full	\N	\N	\N	f	\N	\N	\N	t
13	product_files	product_id	\N	\N	\N	\N	\N	f	t	2	full	\N	\N	\N	f	\N	\N	\N	t
14	product_files	directus_files_id	\N	\N	\N	\N	\N	f	t	3	full	\N	\N	\N	f	\N	\N	\N	t
15	city	id	\N	input	\N	\N	\N	t	t	1	full	\N	\N	\N	f	\N	\N	\N	t
16	city	name	\N	input	\N	\N	\N	f	f	2	full	\N	\N	\N	f	\N	\N	\N	t
17	product	city	m2o	select-dropdown-m2o	{"template":"{{name}}"}	\N	\N	f	f	12	full	\N	\N	\N	f	\N	\N	\N	t
18	tag	id	\N	input	\N	\N	\N	t	t	1	full	\N	\N	\N	f	\N	\N	\N	t
19	tag	name	\N	input	\N	\N	\N	f	f	2	full	\N	\N	\N	f	\N	\N	\N	t
20	product	tag	m2m	list-m2m	\N	\N	\N	f	f	13	full	\N	\N	\N	f	\N	\N	\N	t
21	product_tag	id	\N	\N	\N	\N	\N	f	t	1	full	\N	\N	\N	f	\N	\N	\N	t
22	product_tag	product_id	\N	\N	\N	\N	\N	f	t	2	full	\N	\N	\N	f	\N	\N	\N	t
23	product_tag	tag_id	\N	\N	\N	\N	\N	f	t	3	full	\N	\N	\N	f	\N	\N	\N	t
24	product	position	\N	map	{"defaultView":{"center":{"lng":3.645338005787835,"lat":44.983471668736144},"zoom":5.069946601937506,"bearing":0,"pitch":0},"geometryType":"Point"}	\N	\N	f	f	14	full	\N	\N	\N	f	\N	\N	\N	t
7	product	price	\N	input	\N	\N	\N	f	f	7	half	\N	\N	\N	f	\N	\N	\N	t
8	product	rooms	\N	input	\N	\N	\N	f	f	8	half	\N	\N	\N	f	\N	\N	\N	t
9	product	bedrooms	\N	input	\N	\N	\N	f	f	9	half	\N	\N	\N	f	\N	\N	\N	t
\.


--
-- Data for Name: directus_files; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.directus_files (id, storage, filename_disk, filename_download, title, type, folder, uploaded_by, created_on, modified_by, modified_on, charset, filesize, width, height, duration, embed, description, location, tags, metadata, focal_point_x, focal_point_y, tus_id, tus_data, uploaded_on) FROM stdin;
c3514311-a89d-4009-a106-480e168e5b2d	local	c3514311-a89d-4009-a106-480e168e5b2d.png	Screenshot 2026-05-12 170558.png	Screenshot 2026 05 12 170558	image/png	\N	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 09:57:38.909+01	\N	2026-08-06 09:57:39.003+01	\N	118281	381	265	\N	\N	\N	\N	\N	{}	\N	\N	\N	\N	2026-08-06 09:57:38.999+01
e4cc031d-adc8-492f-81c4-a0a38a35bd0f	local	e4cc031d-adc8-492f-81c4-a0a38a35bd0f.png	Capture d'écran 2026-03-14 144729.png	Capture D'écran 2026 03 14 144729	image/png	\N	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 09:58:10.237+01	\N	2026-08-06 09:58:10.281+01	\N	43608	385	298	\N	\N	\N	\N	\N	{}	\N	\N	\N	\N	2026-08-06 09:58:10.276+01
c6b5b3ae-622d-44cb-89d6-a591ce495d70	local	c6b5b3ae-622d-44cb-89d6-a591ce495d70.png	Capture d'écran 2026-04-21 153532.png	Capture D'écran 2026 04 21 153532	image/png	\N	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 09:58:30.137+01	\N	2026-08-06 09:58:30.213+01	\N	100204	1309	613	\N	\N	\N	\N	\N	{}	\N	\N	\N	\N	2026-08-06 09:58:30.208+01
26b65645-6bbe-41bc-a903-fe0e5fe22c19	local	26b65645-6bbe-41bc-a903-fe0e5fe22c19.png	Capture d'écran 2026-04-20 122324.png	Capture D'écran 2026 04 20 122324	image/png	\N	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 09:58:37.258+01	\N	2026-08-06 09:58:37.305+01	\N	93196	1208	553	\N	\N	\N	\N	\N	{}	\N	\N	\N	\N	2026-08-06 09:58:37.302+01
\.


--
-- Data for Name: directus_flows; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.directus_flows (id, name, icon, color, description, status, trigger, accountability, options, operation, date_created, user_created) FROM stdin;
\.


--
-- Data for Name: directus_folders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.directus_folders (id, name, parent) FROM stdin;
\.


--
-- Data for Name: directus_migrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.directus_migrations (version, name, "timestamp") FROM stdin;
20201028A	Remove Collection Foreign Keys	2026-08-05 20:49:29.77+01
20201029A	Remove System Relations	2026-08-05 20:49:29.802593+01
20201029B	Remove System Collections	2026-08-05 20:49:29.819285+01
20201029C	Remove System Fields	2026-08-05 20:49:29.847032+01
20201105A	Add Cascade System Relations	2026-08-05 20:49:29.95947+01
20201105B	Change Webhook URL Type	2026-08-05 20:49:29.977401+01
20210225A	Add Relations Sort Field	2026-08-05 20:49:29.997826+01
20210304A	Remove Locked Fields	2026-08-05 20:49:30.016177+01
20210312A	Webhooks Collections Text	2026-08-05 20:49:30.04197+01
20210331A	Add Refresh Interval	2026-08-05 20:49:30.056138+01
20210415A	Make Filesize Nullable	2026-08-05 20:49:30.116754+01
20210416A	Add Collections Accountability	2026-08-05 20:49:30.143093+01
20210422A	Remove Files Interface	2026-08-05 20:49:30.156342+01
20210506A	Rename Interfaces	2026-08-05 20:49:30.382199+01
20210510A	Restructure Relations	2026-08-05 20:49:30.455221+01
20210518A	Add Foreign Key Constraints	2026-08-05 20:49:30.469117+01
20210519A	Add System Fk Triggers	2026-08-05 20:49:30.529163+01
20210521A	Add Collections Icon Color	2026-08-05 20:49:30.539536+01
20210525A	Add Insights	2026-08-05 20:49:30.633823+01
20210608A	Add Deep Clone Config	2026-08-05 20:49:30.648549+01
20210626A	Change Filesize Bigint	2026-08-05 20:49:30.700208+01
20210716A	Add Conditions to Fields	2026-08-05 20:49:30.717456+01
20210721A	Add Default Folder	2026-08-05 20:49:30.741209+01
20210802A	Replace Groups	2026-08-05 20:49:30.777192+01
20210803A	Add Required to Fields	2026-08-05 20:49:30.795516+01
20210805A	Update Groups	2026-08-05 20:49:30.822023+01
20210805B	Change Image Metadata Structure	2026-08-05 20:49:30.853905+01
20210811A	Add Geometry Config	2026-08-05 20:49:30.86896+01
20210831A	Remove Limit Column	2026-08-05 20:49:30.883088+01
20210903A	Add Auth Provider	2026-08-05 20:49:30.954324+01
20210907A	Webhooks Collections Not Null	2026-08-05 20:49:30.988324+01
20210910A	Move Module Setup	2026-08-05 20:49:31.012698+01
20210920A	Webhooks URL Not Null	2026-08-05 20:49:31.045152+01
20210924A	Add Collection Organization	2026-08-05 20:49:31.080447+01
20210927A	Replace Fields Group	2026-08-05 20:49:31.115746+01
20210927B	Replace M2M Interface	2026-08-05 20:49:31.125728+01
20210929A	Rename Login Action	2026-08-05 20:49:31.136316+01
20211007A	Update Presets	2026-08-05 20:49:31.167487+01
20211009A	Add Auth Data	2026-08-05 20:49:31.176916+01
20211016A	Add Webhook Headers	2026-08-05 20:49:31.201491+01
20211103A	Set Unique to User Token	2026-08-05 20:49:31.233575+01
20211103B	Update Special Geometry	2026-08-05 20:49:31.248308+01
20211104A	Remove Collections Listing	2026-08-05 20:49:31.26295+01
20211118A	Add Notifications	2026-08-05 20:49:31.306707+01
20211211A	Add Shares	2026-08-05 20:49:31.3546+01
20211230A	Add Project Descriptor	2026-08-05 20:49:31.367031+01
20220303A	Remove Default Project Color	2026-08-05 20:49:31.402315+01
20220308A	Add Bookmark Icon and Color	2026-08-05 20:49:31.416858+01
20220314A	Add Translation Strings	2026-08-05 20:49:31.433251+01
20220322A	Rename Field Typecast Flags	2026-08-05 20:49:31.447216+01
20220323A	Add Field Validation	2026-08-05 20:49:31.459357+01
20220325A	Fix Typecast Flags	2026-08-05 20:49:31.471517+01
20220325B	Add Default Language	2026-08-05 20:49:31.499698+01
20220402A	Remove Default Value Panel Icon	2026-08-05 20:49:31.524402+01
20220429A	Add Flows	2026-08-05 20:49:31.591241+01
20220429B	Add Color to Insights Icon	2026-08-05 20:49:31.599503+01
20220429C	Drop Non Null From IP of Activity	2026-08-05 20:49:31.61437+01
20220429D	Drop Non Null From Sender of Notifications	2026-08-05 20:49:31.630001+01
20220614A	Rename Hook Trigger to Event	2026-08-05 20:49:31.645439+01
20220801A	Update Notifications Timestamp Column	2026-08-05 20:49:31.682439+01
20220802A	Add Custom Aspect Ratios	2026-08-05 20:49:31.69135+01
20220826A	Add Origin to Accountability	2026-08-05 20:49:31.710917+01
20230401A	Update Material Icons	2026-08-05 20:49:31.744955+01
20230525A	Add Preview Settings	2026-08-05 20:49:31.758831+01
20230526A	Migrate Translation Strings	2026-08-05 20:49:31.79389+01
20230721A	Require Shares Fields	2026-08-05 20:49:31.817988+01
20230823A	Add Content Versioning	2026-08-05 20:49:31.868127+01
20230927A	Themes	2026-08-05 20:49:31.911347+01
20231009A	Update CSV Fields to Text	2026-08-05 20:49:31.919334+01
20231009B	Update Panel Options	2026-08-05 20:49:31.929382+01
20231010A	Add Extensions	2026-08-05 20:49:31.950438+01
20231215A	Add Focalpoints	2026-08-05 20:49:31.96077+01
20240122A	Add Report URL Fields	2026-08-05 20:49:31.975464+01
20240204A	Marketplace	2026-08-05 20:49:32.049331+01
20240305A	Change Useragent Type	2026-08-05 20:49:32.087939+01
20240311A	Deprecate Webhooks	2026-08-05 20:49:32.136625+01
20240422A	Public Registration	2026-08-05 20:49:32.157475+01
20240515A	Add Session Window	2026-08-05 20:49:32.16546+01
20240701A	Add Tus Data	2026-08-05 20:49:32.174176+01
20240716A	Update Files Date Fields	2026-08-05 20:49:32.1909+01
20240806A	Permissions Policies	2026-08-05 20:49:32.277182+01
20240817A	Update Icon Fields Length	2026-08-05 20:49:32.341892+01
20240909A	Separate Comments	2026-08-05 20:49:32.375525+01
20240909B	Consolidate Content Versioning	2026-08-05 20:49:32.386345+01
20240924A	Migrate Legacy Comments	2026-08-05 20:49:32.42237+01
20240924B	Populate Versioning Deltas	2026-08-05 20:49:32.434441+01
20250224A	Visual Editor	2026-08-05 20:49:32.451249+01
20250609A	License Banner	2026-08-05 20:49:32.465153+01
20250613A	Add Project ID	2026-08-05 20:49:32.505924+01
20250718A	Add Direction	2026-08-05 20:49:32.519065+01
20250813A	Add MCP	2026-08-05 20:49:32.538476+01
20251012A	Add Field Searchable	2026-08-05 20:49:32.548872+01
20251014A	Add Project Owner	2026-08-05 20:49:32.667244+01
20251028A	Add Retention Indexes	2026-08-05 20:49:32.749813+01
20251103A	Add AI Settings	2026-08-05 20:49:32.757476+01
20251224A	Remove Webhooks	2026-08-05 20:49:32.772517+01
20260110A	Add AI Provider Settings	2026-08-05 20:49:32.785104+01
20260113A	Add Revisions Index	2026-08-05 20:49:32.809998+01
20260128A	Add Collaborative Editing	2026-08-05 20:49:32.816904+01
20260204A	Add Deployment	2026-08-05 20:49:32.862109+01
20260211A	Add Deployment Webhooks	2026-08-05 20:49:32.874526+01
20260217A	Null Item Versions	2026-08-05 20:49:32.884115+01
20260312A	Add AI Translation Settings	2026-08-05 20:49:32.890399+01
20260507A	Add Licensing	2026-08-05 20:49:32.90063+01
20260512A	Add Autosave Revision Interval	2026-08-05 20:49:32.908074+01
20260512B	Add MCP Oauth	2026-08-05 20:49:33.076848+01
20260727A	Add Default Save Action	2026-08-05 20:49:33.082891+01
\.


--
-- Data for Name: directus_notifications; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.directus_notifications (id, "timestamp", status, recipient, sender, subject, message, collection, item) FROM stdin;
\.


--
-- Data for Name: directus_oauth_clients; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.directus_oauth_clients (client_id, client_name, redirect_uris, grant_types, token_endpoint_auth_method, client_secret_hash, registration_type, client_uri, logo_uri, tos_uri, policy_uri, metadata_fetched_at, metadata_expires_at, metadata_etag, date_created) FROM stdin;
\.


--
-- Data for Name: directus_oauth_codes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.directus_oauth_codes (id, code_hash, client, "user", redirect_uri, resource, code_challenge, code_challenge_method, scope, expires_at, used_at) FROM stdin;
\.


--
-- Data for Name: directus_oauth_consents; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.directus_oauth_consents (id, "user", client, redirect_uri, scope, date_created, date_updated) FROM stdin;
\.


--
-- Data for Name: directus_oauth_tokens; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.directus_oauth_tokens (id, client, "user", session, previous_session, resource, code_hash, scope, expires_at, date_created) FROM stdin;
\.


--
-- Data for Name: directus_operations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.directus_operations (id, name, key, type, position_x, position_y, options, resolve, reject, flow, date_created, user_created) FROM stdin;
\.


--
-- Data for Name: directus_panels; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.directus_panels (id, dashboard, name, icon, color, show_header, note, type, position_x, position_y, width, height, options, date_created, user_created) FROM stdin;
\.


--
-- Data for Name: directus_permissions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.directus_permissions (id, collection, action, permissions, validation, presets, fields, policy) FROM stdin;
1	product	create	\N	\N	\N	*	abf8a154-5b1c-4a46-ac9c-7300570f4f17
2	product	read	\N	\N	\N	*	abf8a154-5b1c-4a46-ac9c-7300570f4f17
3	product	update	\N	\N	\N	*	abf8a154-5b1c-4a46-ac9c-7300570f4f17
4	product	delete	\N	\N	\N	*	abf8a154-5b1c-4a46-ac9c-7300570f4f17
5	product	share	\N	\N	\N	*	abf8a154-5b1c-4a46-ac9c-7300570f4f17
\.


--
-- Data for Name: directus_policies; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.directus_policies (id, name, icon, description, ip_access, enforce_tfa, admin_access, app_access) FROM stdin;
abf8a154-5b1c-4a46-ac9c-7300570f4f17	$t:public_label	public	$t:public_description	\N	f	f	f
770e83c5-81bf-4311-b8c6-f3d2d1244371	Administrator	verified	$t:admin_description	\N	f	t	t
\.


--
-- Data for Name: directus_presets; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.directus_presets (id, bookmark, "user", role, collection, search, layout, layout_query, layout_options, refresh_interval, filter, icon, color) FROM stdin;
3	\N	bfcf8078-f00f-464c-a441-ab26a99369de	\N	tag	\N	\N	{"tabular":{"page":1}}	\N	\N	\N	bookmark	\N
1	\N	bfcf8078-f00f-464c-a441-ab26a99369de	\N	city	\N	\N	{"tabular":{"page":1}}	\N	\N	\N	bookmark	\N
2	\N	bfcf8078-f00f-464c-a441-ab26a99369de	\N	product	\N	\N	{"tabular":{"page":1}}	\N	\N	\N	bookmark	\N
\.


--
-- Data for Name: directus_relations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.directus_relations (id, many_collection, many_field, one_collection, one_field, one_collection_field, one_allowed_collections, junction_field, sort_field, one_deselect_action) FROM stdin;
1	product	user_created	directus_users	\N	\N	\N	\N	\N	nullify
2	product	thumbnail	directus_files	\N	\N	\N	\N	\N	nullify
3	product_files	directus_files_id	directus_files	\N	\N	\N	product_id	\N	nullify
4	product_files	product_id	product	images	\N	\N	directus_files_id	\N	nullify
5	product	city	city	\N	\N	\N	\N	\N	nullify
6	product_tag	tag_id	tag	\N	\N	\N	product_id	\N	nullify
7	product_tag	product_id	product	tag	\N	\N	tag_id	\N	nullify
\.


--
-- Data for Name: directus_revisions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.directus_revisions (id, activity, collection, item, data, delta, parent, version) FROM stdin;
1	2	directus_fields	1	{"sort":1,"hidden":true,"interface":"input","readonly":true,"field":"id"}	{"sort":1,"hidden":true,"interface":"input","readonly":true,"field":"id"}	\N	\N
2	3	directus_fields	2	{"sort":2,"special":["cast-boolean"],"interface":"boolean","display":"boolean","display_options":{"iconOn":"archive","colorOn":"var(--theme--foreground-subdued)","labelOn":"$t:archived","iconOff":"unarchive","colorOff":"transparent","labelOff":"$t:not_archived"},"field":"archived"}	{"sort":2,"special":["cast-boolean"],"interface":"boolean","display":"boolean","display_options":{"iconOn":"archive","colorOn":"var(--theme--foreground-subdued)","labelOn":"$t:archived","iconOff":"unarchive","colorOff":"transparent","labelOff":"$t:not_archived"},"field":"archived"}	\N	\N
3	4	directus_fields	3	{"sort":3,"special":["user-created"],"interface":"select-dropdown-m2o","options":{"template":"{{avatar}} {{first_name}} {{last_name}}"},"display":"user","readonly":true,"hidden":true,"width":"half","field":"user_created"}	{"sort":3,"special":["user-created"],"interface":"select-dropdown-m2o","options":{"template":"{{avatar}} {{first_name}} {{last_name}}"},"display":"user","readonly":true,"hidden":true,"width":"half","field":"user_created"}	\N	\N
4	5	directus_fields	4	{"sort":4,"special":["date-created"],"interface":"datetime","readonly":true,"hidden":true,"width":"half","display":"datetime","display_options":{"relative":true},"field":"date_created"}	{"sort":4,"special":["date-created"],"interface":"datetime","readonly":true,"hidden":true,"width":"half","display":"datetime","display_options":{"relative":true},"field":"date_created"}	\N	\N
5	6	directus_fields	5	{"sort":5,"special":["date-updated"],"interface":"datetime","readonly":true,"hidden":true,"width":"half","display":"datetime","display_options":{"relative":true},"field":"date_updated"}	{"sort":5,"special":["date-updated"],"interface":"datetime","readonly":true,"hidden":true,"width":"half","display":"datetime","display_options":{"relative":true},"field":"date_updated"}	\N	\N
6	7	directus_collections	product	{"archive_field":"archived","archive_value":"true","unarchive_value":"false","singleton":false,"collection":"product"}	{"archive_field":"archived","archive_value":"true","unarchive_value":"false","singleton":false,"collection":"product"}	\N	\N
7	8	directus_fields	6	{"sort":6,"interface":"input","special":null,"field":"title"}	{"sort":6,"interface":"input","special":null,"field":"title"}	\N	\N
8	9	directus_fields	7	{"sort":7,"interface":"input","special":null,"field":"price"}	{"sort":7,"interface":"input","special":null,"field":"price"}	\N	\N
9	10	directus_fields	8	{"sort":8,"interface":"input","special":null,"field":"rooms"}	{"sort":8,"interface":"input","special":null,"field":"rooms"}	\N	\N
10	11	directus_fields	9	{"sort":9,"interface":"input","special":null,"field":"bedrooms"}	{"sort":9,"interface":"input","special":null,"field":"bedrooms"}	\N	\N
11	12	directus_fields	10	{"sort":10,"interface":"file-image","special":["file"],"field":"thumbnail"}	{"sort":10,"interface":"file-image","special":["file"],"field":"thumbnail"}	\N	\N
12	13	directus_fields	11	{"sort":11,"interface":"files","special":["files"],"field":"images"}	{"sort":11,"interface":"files","special":["files"],"field":"images"}	\N	\N
13	14	directus_fields	12	{"sort":1,"hidden":true,"field":"id"}	{"sort":1,"hidden":true,"field":"id"}	\N	\N
14	15	directus_collections	product_files	{"hidden":true,"icon":"import_export","collection":"product_files"}	{"hidden":true,"icon":"import_export","collection":"product_files"}	\N	\N
15	16	directus_fields	13	{"sort":2,"hidden":true,"field":"product_id"}	{"sort":2,"hidden":true,"field":"product_id"}	\N	\N
16	17	directus_fields	14	{"sort":3,"hidden":true,"field":"directus_files_id"}	{"sort":3,"hidden":true,"field":"directus_files_id"}	\N	\N
17	18	directus_files	c3514311-a89d-4009-a106-480e168e5b2d	{"storage":"local","title":"Screenshot 2026 05 12 170558","filename_download":"Screenshot 2026-05-12 170558.png","type":"image/png"}	{"storage":"local","title":"Screenshot 2026 05 12 170558","filename_download":"Screenshot 2026-05-12 170558.png","type":"image/png"}	\N	\N
18	19	directus_files	e4cc031d-adc8-492f-81c4-a0a38a35bd0f	{"storage":"local","title":"Capture D'écran 2026 03 14 144729","filename_download":"Capture d'écran 2026-03-14 144729.png","type":"image/png"}	{"storage":"local","title":"Capture D'écran 2026 03 14 144729","filename_download":"Capture d'écran 2026-03-14 144729.png","type":"image/png"}	\N	\N
19	20	directus_files	c6b5b3ae-622d-44cb-89d6-a591ce495d70	{"storage":"local","title":"Capture D'écran 2026 04 21 153532","filename_download":"Capture d'écran 2026-04-21 153532.png","type":"image/png"}	{"storage":"local","title":"Capture D'écran 2026 04 21 153532","filename_download":"Capture d'écran 2026-04-21 153532.png","type":"image/png"}	\N	\N
20	21	directus_files	26b65645-6bbe-41bc-a903-fe0e5fe22c19	{"storage":"local","title":"Capture D'écran 2026 04 20 122324","filename_download":"Capture d'écran 2026-04-20 122324.png","type":"image/png"}	{"storage":"local","title":"Capture D'écran 2026 04 20 122324","filename_download":"Capture d'écran 2026-04-20 122324.png","type":"image/png"}	\N	\N
24	25	product	1	{"title":"Appartement à saisir","price":250000,"rooms":3,"bedrooms":2}	{"title":"Appartement à saisir","price":250000,"rooms":3,"bedrooms":2}	\N	\N
21	22	product_files	1	\N	\N	24	\N
22	23	product_files	2	\N	\N	24	\N
23	24	product_files	3	\N	\N	24	\N
25	26	directus_fields	15	{"sort":1,"hidden":true,"interface":"input","readonly":true,"field":"id"}	{"sort":1,"hidden":true,"interface":"input","readonly":true,"field":"id"}	\N	\N
26	27	directus_collections	city	{"singleton":false,"collection":"city"}	{"singleton":false,"collection":"city"}	\N	\N
27	28	directus_fields	16	{"sort":2,"interface":"input","special":null,"field":"name"}	{"sort":2,"interface":"input","special":null,"field":"name"}	\N	\N
28	29	directus_fields	17	{"sort":12,"interface":"select-dropdown-m2o","special":["m2o"],"options":{"template":"{{name}}"},"field":"city"}	{"sort":12,"interface":"select-dropdown-m2o","special":["m2o"],"options":{"template":"{{name}}"},"field":"city"}	\N	\N
29	30	city	1	{"name":"Montpellier "}	{"name":"Montpellier "}	\N	\N
30	31	city	2	{"name":"Toulouse"}	{"name":"Toulouse"}	\N	\N
31	32	product	1	{"id":1,"archived":false,"date_created":"2026-08-06T08:58:40.724Z","date_updated":"2026-08-06T09:08:25.445Z","title":"Appartement à saisir","price":250000,"rooms":3,"bedrooms":2}	{"city":1,"date_updated":"2026-08-06T09:08:25.445Z"}	\N	\N
32	33	directus_fields	18	{"sort":1,"hidden":true,"interface":"input","readonly":true,"field":"id"}	{"sort":1,"hidden":true,"interface":"input","readonly":true,"field":"id"}	\N	\N
33	34	directus_collections	tag	{"singleton":false,"collection":"tag"}	{"singleton":false,"collection":"tag"}	\N	\N
34	35	directus_fields	19	{"sort":2,"interface":"input","special":null,"field":"name"}	{"sort":2,"interface":"input","special":null,"field":"name"}	\N	\N
35	36	directus_fields	20	{"sort":13,"interface":"list-m2m","special":["m2m"],"field":"tag"}	{"sort":13,"interface":"list-m2m","special":["m2m"],"field":"tag"}	\N	\N
36	37	directus_fields	21	{"sort":1,"hidden":true,"field":"id"}	{"sort":1,"hidden":true,"field":"id"}	\N	\N
37	38	directus_collections	product_tag	{"hidden":true,"icon":"import_export","collection":"product_tag"}	{"hidden":true,"icon":"import_export","collection":"product_tag"}	\N	\N
38	39	directus_fields	22	{"sort":2,"hidden":true,"field":"product_id"}	{"sort":2,"hidden":true,"field":"product_id"}	\N	\N
39	40	directus_fields	23	{"sort":3,"hidden":true,"field":"tag_id"}	{"sort":3,"hidden":true,"field":"tag_id"}	\N	\N
40	41	directus_fields	24	{"sort":14,"interface":"map","special":null,"options":{"defaultView":{"center":{"lng":3.645338005787835,"lat":44.983471668736144},"zoom":5.069946601937506,"bearing":0,"pitch":0},"geometryType":"Point"},"required":false,"field":"position"}	{"sort":14,"interface":"map","special":null,"options":{"defaultView":{"center":{"lng":3.645338005787835,"lat":44.983471668736144},"zoom":5.069946601937506,"bearing":0,"pitch":0},"geometryType":"Point"},"required":false,"field":"position"}	\N	\N
41	42	directus_collections	tag	{"collection":"tag","icon":null,"note":null,"display_template":"{{name}}","hidden":false,"singleton":false,"translations":null,"archive_field":null,"archive_app_filter":true,"archive_value":null,"unarchive_value":null,"sort_field":null,"accountability":"all","color":null,"item_duplication_fields":null,"sort":null,"collapse":"open","preview_url":null,"versioning":false,"status":"active","autosave_revision_interval":null}	{"display_template":"{{name}}"}	\N	\N
42	43	tag	1	{"name":"Ascenseur "}	{"name":"Ascenseur "}	\N	\N
43	44	tag	2	{"name":"Parking"}	{"name":"Parking"}	\N	\N
46	47	tag	3	{"name":"Accès PMR"}	{"name":"Accès PMR"}	47	\N
48	49	product	1	{"id":1,"archived":false,"date_created":"2026-08-06T08:58:40.724Z","date_updated":"2026-08-06T09:25:35.221Z","title":"Appartement à saisir","price":250000,"rooms":3,"bedrooms":2,"position":"POINT (3.826486147718498 43.70308354029868)"}	{"position":"POINT (3.826486147718498 43.70308354029868)","date_updated":"2026-08-06T09:25:35.221Z"}	\N	\N
44	45	product_tag	1	\N	\N	48	\N
45	46	product_tag	2	\N	\N	48	\N
47	48	product_tag	3	\N	\N	48	\N
49	50	directus_fields	7	{"id":7,"field":"price","special":null,"interface":"input","options":null,"display":null,"display_options":null,"readonly":false,"hidden":false,"sort":7,"width":"half","translations":null,"note":null,"conditions":null,"required":false,"validation":null,"validation_message":null,"searchable":true}	{"collection":"product","field":"price","width":"half"}	\N	\N
50	51	directus_fields	8	{"id":8,"field":"rooms","special":null,"interface":"input","options":null,"display":null,"display_options":null,"readonly":false,"hidden":false,"sort":8,"width":"half","translations":null,"note":null,"conditions":null,"required":false,"validation":null,"validation_message":null,"searchable":true}	{"collection":"product","field":"rooms","width":"half"}	\N	\N
51	52	directus_fields	9	{"id":9,"field":"bedrooms","special":null,"interface":"input","options":null,"display":null,"display_options":null,"readonly":false,"hidden":false,"sort":9,"width":"half","translations":null,"note":null,"conditions":null,"required":false,"validation":null,"validation_message":null,"searchable":true}	{"collection":"product","field":"bedrooms","width":"half"}	\N	\N
52	53	directus_permissions	1	{"permissions":null,"validation":null,"fields":["*"],"presets":null,"collection":"product","action":"create"}	{"permissions":null,"validation":null,"fields":["*"],"presets":null,"collection":"product","action":"create"}	\N	\N
53	54	directus_permissions	2	{"permissions":null,"validation":null,"fields":["*"],"presets":null,"collection":"product","action":"read"}	{"permissions":null,"validation":null,"fields":["*"],"presets":null,"collection":"product","action":"read"}	\N	\N
54	55	directus_permissions	3	{"permissions":null,"validation":null,"fields":["*"],"presets":null,"collection":"product","action":"update"}	{"permissions":null,"validation":null,"fields":["*"],"presets":null,"collection":"product","action":"update"}	\N	\N
55	56	directus_permissions	4	{"permissions":null,"validation":null,"fields":["*"],"presets":null,"collection":"product","action":"delete"}	{"permissions":null,"validation":null,"fields":["*"],"presets":null,"collection":"product","action":"delete"}	\N	\N
56	57	directus_permissions	5	{"permissions":null,"validation":null,"fields":["*"],"presets":null,"collection":"product","action":"share"}	{"permissions":null,"validation":null,"fields":["*"],"presets":null,"collection":"product","action":"share"}	\N	\N
57	59	directus_permissions	1	{"id":1,"collection":"product","action":"create","permissions":null,"validation":null,"presets":null,"fields":["*"]}	{"collection":"product","action":"create","permissions":null,"validation":null,"presets":null,"fields":["*"],"policy":"abf8a154-5b1c-4a46-ac9c-7300570f4f17"}	\N	\N
58	60	directus_permissions	2	{"id":2,"collection":"product","action":"read","permissions":null,"validation":null,"presets":null,"fields":["*"]}	{"collection":"product","action":"read","permissions":null,"validation":null,"presets":null,"fields":["*"],"policy":"abf8a154-5b1c-4a46-ac9c-7300570f4f17"}	\N	\N
59	61	directus_permissions	3	{"id":3,"collection":"product","action":"update","permissions":null,"validation":null,"presets":null,"fields":["*"]}	{"collection":"product","action":"update","permissions":null,"validation":null,"presets":null,"fields":["*"],"policy":"abf8a154-5b1c-4a46-ac9c-7300570f4f17"}	\N	\N
60	62	directus_permissions	4	{"id":4,"collection":"product","action":"delete","permissions":null,"validation":null,"presets":null,"fields":["*"]}	{"collection":"product","action":"delete","permissions":null,"validation":null,"presets":null,"fields":["*"],"policy":"abf8a154-5b1c-4a46-ac9c-7300570f4f17"}	\N	\N
61	63	directus_permissions	5	{"id":5,"collection":"product","action":"share","permissions":null,"validation":null,"presets":null,"fields":["*"]}	{"collection":"product","action":"share","permissions":null,"validation":null,"presets":null,"fields":["*"],"policy":"abf8a154-5b1c-4a46-ac9c-7300570f4f17"}	\N	\N
62	65	directus_users	bfcf8078-f00f-464c-a441-ab26a99369de	{"id":"bfcf8078-f00f-464c-a441-ab26a99369de","first_name":"Admin","last_name":"User","email":"admin@example.com","password":"**********","location":null,"title":null,"description":null,"tags":null,"language":null,"tfa_secret":null,"status":"active","token":"**********","last_access":"2026-08-06T10:56:52.776Z","last_page":"/users/bfcf8078-f00f-464c-a441-ab26a99369de","provider":"default","external_identifier":null,"auth_data":null,"email_notifications":true,"appearance":null,"theme_dark":null,"theme_light":null,"theme_light_overrides":null,"theme_dark_overrides":null,"text_direction":"auto"}	{"token":"**********"}	\N	\N
63	66	directus_users	bfcf8078-f00f-464c-a441-ab26a99369de	{"id":"bfcf8078-f00f-464c-a441-ab26a99369de","first_name":"Admin","last_name":"User","email":"admin@example.com","password":"**********","location":null,"title":null,"description":null,"tags":null,"language":null,"tfa_secret":null,"status":"active","token":null,"last_access":"2026-08-06T10:56:52.776Z","last_page":"/users/bfcf8078-f00f-464c-a441-ab26a99369de","provider":"default","external_identifier":null,"auth_data":null,"email_notifications":true,"appearance":null,"theme_dark":null,"theme_light":null,"theme_light_overrides":null,"theme_dark_overrides":null,"text_direction":"auto"}	{"token":null}	\N	\N
64	67	directus_users	bfcf8078-f00f-464c-a441-ab26a99369de	{"id":"bfcf8078-f00f-464c-a441-ab26a99369de","first_name":"Admin","last_name":"User","email":"admin@example.com","password":"**********","location":null,"title":null,"description":null,"tags":null,"language":null,"tfa_secret":null,"status":"active","token":"**********","last_access":"2026-08-06T10:56:52.776Z","last_page":"/users/bfcf8078-f00f-464c-a441-ab26a99369de","provider":"default","external_identifier":null,"auth_data":null,"email_notifications":true,"appearance":null,"theme_dark":null,"theme_light":null,"theme_light_overrides":null,"theme_dark_overrides":null,"text_direction":"auto"}	{"token":"**********"}	\N	\N
65	69	directus_settings	1	{"id":1,"project_name":"Directus","project_url":null,"project_color":"#6644FF","public_note":null,"auth_login_attempts":25,"auth_password_policy":null,"storage_asset_transform":"all","storage_asset_presets":null,"custom_css":null,"basemaps":null,"mapbox_key":null,"module_bar":null,"project_descriptor":null,"default_language":"fr-FR","custom_aspect_ratios":null,"default_appearance":"auto","default_theme_light":null,"theme_light_overrides":null,"default_theme_dark":null,"theme_dark_overrides":null,"report_error_url":null,"report_bug_url":null,"report_feature_url":null,"public_registration":false,"public_registration_verify_email":true,"public_registration_email_filter":null,"visual_editor_urls":null,"project_id":"019fd379-56cb-722a-9e29-163e6f0c2fb3","mcp_enabled":false,"mcp_allow_deletes":false,"mcp_prompts_collection":null,"mcp_system_prompt_enabled":true,"mcp_system_prompt":null,"project_owner":null,"project_usage":null,"org_name":null,"product_updates":null,"project_status":null,"ai_openai_api_key":null,"ai_anthropic_api_key":null,"ai_system_prompt":null,"ai_google_api_key":null,"ai_openai_compatible_api_key":null,"ai_openai_compatible_base_url":null,"ai_openai_compatible_name":null,"ai_openai_compatible_models":null,"ai_openai_compatible_headers":null,"ai_openai_allowed_models":["gpt-5.4-nano","gpt-5.4-mini","gpt-5.4"],"ai_anthropic_allowed_models":["claude-haiku-4-5","claude-sonnet-4-6"],"ai_google_allowed_models":["gemini-3-pro-preview","gemini-3-flash-preview","gemini-2.5-pro","gemini-2.5-flash"],"collaborative_editing_enabled":false,"ai_translation_default_model":null,"ai_translation_glossary":null,"ai_translation_style_guide":null,"license_key":null,"license_token":null,"mcp_oauth_enabled":false,"mcp_oauth_dcr_enabled":false,"mcp_oauth_cimd_enabled":false,"default_save_action":"save-and-quit"}	{"default_language":"fr-FR"}	\N	\N
66	71	product	6	{"title":"Appartement à saisir test","price":223333,"rooms":5,"bedrooms":3}	{"title":"Appartement à saisir test","price":223333,"rooms":5,"bedrooms":3}	\N	\N
67	73	product	7	{"title":"test","price":3335,"rooms":666,"bedrooms":1}	{"title":"test","price":3335,"rooms":666,"bedrooms":1}	\N	\N
68	76	product	8	{"title":"test","price":23330,"rooms":4,"bedrooms":3}	{"title":"test","price":23330,"rooms":4,"bedrooms":3}	\N	\N
69	77	product	8	{"id":8,"archived":false,"date_created":"2026-08-12T10:01:26.392Z","date_updated":"2026-08-12T11:04:56.997Z","title":"local","price":23330,"rooms":4,"bedrooms":3,"position":null}	{"title":"local","price":23330,"rooms":4,"bedrooms":3,"date_updated":"2026-08-12T11:04:56.997Z"}	\N	\N
70	78	product	6	{"id":6,"archived":false,"date_created":"2026-08-10T17:19:45.099Z","date_updated":"2026-08-12T11:09:13.707Z","title":"test1","price":223333,"rooms":5,"bedrooms":3,"position":null}	{"title":"test1","price":223333,"rooms":5,"bedrooms":3,"date_updated":"2026-08-12T11:09:13.707Z"}	\N	\N
\.


--
-- Data for Name: directus_roles; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.directus_roles (id, name, icon, description, parent) FROM stdin;
a11fb84a-901c-4666-9c5e-4d41eb3bee99	Administrator	verified	$t:admin_description	\N
\.


--
-- Data for Name: directus_sessions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.directus_sessions (token, "user", expires, ip, user_agent, share, origin, next_token, oauth_client) FROM stdin;
MiuZfNokuwbJ4HUZ3Jxx5GN78xQ15TMO_UfWZMUV53tNrfUldE3g3_WVUSu4dTXb	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-17 12:32:31.003+01	172.21.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36	\N	http://localhost:8055	\N	\N
8RkSYecucTNTkNdFCBK3yF2UUp7L4RBxz9CPFx-bqU3pH9o9S-6WQpaax_SVhPPo	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-12 12:11:07.765+01	172.20.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36	\N	http://localhost:8055	F0_c4cJ-dtIOz1Thr3lf9P_IvZNOsf5KL0HzvB7_vCWUg9l-VAGhloMUlfybFeyj	\N
F0_c4cJ-dtIOz1Thr3lf9P_IvZNOsf5KL0HzvB7_vCWUg9l-VAGhloMUlfybFeyj	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-13 12:10:57.764+01	172.20.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36	\N	http://localhost:8055	\N	\N
\.


--
-- Data for Name: directus_settings; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.directus_settings (id, project_name, project_url, project_color, project_logo, public_foreground, public_background, public_note, auth_login_attempts, auth_password_policy, storage_asset_transform, storage_asset_presets, custom_css, storage_default_folder, basemaps, mapbox_key, module_bar, project_descriptor, default_language, custom_aspect_ratios, public_favicon, default_appearance, default_theme_light, theme_light_overrides, default_theme_dark, theme_dark_overrides, report_error_url, report_bug_url, report_feature_url, public_registration, public_registration_verify_email, public_registration_role, public_registration_email_filter, visual_editor_urls, project_id, mcp_enabled, mcp_allow_deletes, mcp_prompts_collection, mcp_system_prompt_enabled, mcp_system_prompt, project_owner, project_usage, org_name, product_updates, project_status, ai_openai_api_key, ai_anthropic_api_key, ai_system_prompt, ai_google_api_key, ai_openai_compatible_api_key, ai_openai_compatible_base_url, ai_openai_compatible_name, ai_openai_compatible_models, ai_openai_compatible_headers, ai_openai_allowed_models, ai_anthropic_allowed_models, ai_google_allowed_models, collaborative_editing_enabled, ai_translation_default_model, ai_translation_glossary, ai_translation_style_guide, license_key, license_token, mcp_oauth_enabled, mcp_oauth_dcr_enabled, mcp_oauth_cimd_enabled, default_save_action) FROM stdin;
1	Directus	\N	#6644FF	\N	\N	\N	\N	25	\N	all	\N	\N	\N	\N	\N	\N	\N	fr-FR	\N	\N	auto	\N	\N	\N	\N	\N	\N	\N	f	t	\N	\N	\N	019fd379-56cb-722a-9e29-163e6f0c2fb3	f	f	\N	t	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	["gpt-5.4-nano","gpt-5.4-mini","gpt-5.4"]	["claude-haiku-4-5","claude-sonnet-4-6"]	["gemini-3-pro-preview","gemini-3-flash-preview","gemini-2.5-pro","gemini-2.5-flash"]	f	\N	\N	\N	\N	\N	f	f	f	save-and-quit
\.


--
-- Data for Name: directus_shares; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.directus_shares (id, name, collection, item, role, password, user_created, date_created, date_start, date_end, times_used, max_uses) FROM stdin;
\.


--
-- Data for Name: directus_translations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.directus_translations (id, language, key, value) FROM stdin;
\.


--
-- Data for Name: directus_users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.directus_users (id, first_name, last_name, email, password, location, title, description, tags, avatar, language, tfa_secret, status, role, token, last_access, last_page, provider, external_identifier, auth_data, email_notifications, appearance, theme_dark, theme_light, theme_light_overrides, theme_dark_overrides, text_direction) FROM stdin;
bfcf8078-f00f-464c-a441-ab26a99369de	Admin	User	admin@example.com	$argon2id$v=19$m=65536,t=3,p=4$BHRYvEHOarzYZ/MqYgpRNw$sUwepyEkdW/GKrDJPIHTboNfL0Fm63kEw6H5VSoPFdc	\N	\N	\N	\N	\N	\N	\N	active	a11fb84a-901c-4666-9c5e-4d41eb3bee99	4Ip3LWdiHc2Htt8KUOUGVyVqGmtNRFrq	2026-08-12 12:10:57.791+01	/users	default	\N	\N	t	\N	\N	\N	\N	\N	auto
\.


--
-- Data for Name: directus_versions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.directus_versions (id, key, name, collection, item, hash, date_created, date_updated, user_created, user_updated, delta) FROM stdin;
\.


--
-- Data for Name: product; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.product (id, archived, user_created, date_created, date_updated, title, price, rooms, bedrooms, thumbnail, city, "position") FROM stdin;
1	f	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 09:58:40.724+01	2026-08-06 10:25:35.221+01	Appartement à saisir	250000	3	2	c3514311-a89d-4009-a106-480e168e5b2d	1	POINT (3.826486147718498 43.70308354029868)
2	f	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 11:38:12.073693+01	2026-08-06 11:38:12.073693+01	Appartement à saisir	250000	3	2	c3514311-a89d-4009-a106-480e168e5b2d	1	POINT (3.826486147718498 43.70308354029868)
3	f	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 11:38:37.93848+01	2026-08-06 11:38:37.93848+01	Appartement à saisir	250000	3	2	c3514311-a89d-4009-a106-480e168e5b2d	1	POINT (3.826486147718498 43.70308354029868)
4	f	bfcf8078-f00f-464c-a441-ab26a99369de	2026-08-06 11:38:39.496726+01	2026-08-06 11:38:39.496726+01	Appartement à saisir	250000	3	2	c3514311-a89d-4009-a106-480e168e5b2d	1	POINT (3.826486147718498 43.70308354029868)
8	f	\N	2026-08-12 11:01:26.392+01	2026-08-12 12:04:56.997+01	local	23330	4	3	\N	\N	\N
\.


--
-- Data for Name: product_files; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.product_files (id, product_id, directus_files_id) FROM stdin;
1	1	e4cc031d-adc8-492f-81c4-a0a38a35bd0f
2	1	c6b5b3ae-622d-44cb-89d6-a591ce495d70
3	1	26b65645-6bbe-41bc-a903-fe0e5fe22c19
\.


--
-- Data for Name: product_tag; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.product_tag (id, product_id, tag_id) FROM stdin;
1	1	1
2	1	2
3	1	3
\.


--
-- Data for Name: tag; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tag (id, name) FROM stdin;
1	Ascenseur 
2	Parking
3	Accès PMR
\.


--
-- Name: city_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.city_id_seq', 2, true);


--
-- Name: directus_activity_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.directus_activity_id_seq', 79, true);


--
-- Name: directus_fields_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.directus_fields_id_seq', 24, true);


--
-- Name: directus_notifications_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.directus_notifications_id_seq', 1, false);


--
-- Name: directus_permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.directus_permissions_id_seq', 5, true);


--
-- Name: directus_presets_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.directus_presets_id_seq', 3, true);


--
-- Name: directus_relations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.directus_relations_id_seq', 7, true);


--
-- Name: directus_revisions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.directus_revisions_id_seq', 70, true);


--
-- Name: directus_settings_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.directus_settings_id_seq', 1, true);


--
-- Name: product_files_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.product_files_id_seq', 3, true);


--
-- Name: product_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.product_id_seq', 8, true);


--
-- Name: product_tag_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.product_tag_id_seq', 3, true);


--
-- Name: tag_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tag_id_seq', 3, true);


--
-- Name: city city_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.city
    ADD CONSTRAINT city_pkey PRIMARY KEY (id);


--
-- Name: directus_access directus_access_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_access
    ADD CONSTRAINT directus_access_pkey PRIMARY KEY (id);


--
-- Name: directus_activity directus_activity_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_activity
    ADD CONSTRAINT directus_activity_pkey PRIMARY KEY (id);


--
-- Name: directus_collections directus_collections_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_collections
    ADD CONSTRAINT directus_collections_pkey PRIMARY KEY (collection);


--
-- Name: directus_comments directus_comments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_comments
    ADD CONSTRAINT directus_comments_pkey PRIMARY KEY (id);


--
-- Name: directus_dashboards directus_dashboards_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_dashboards
    ADD CONSTRAINT directus_dashboards_pkey PRIMARY KEY (id);


--
-- Name: directus_deployment_projects directus_deployment_projects_deployment_external_id_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_deployment_projects
    ADD CONSTRAINT directus_deployment_projects_deployment_external_id_unique UNIQUE (deployment, external_id);


--
-- Name: directus_deployment_projects directus_deployment_projects_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_deployment_projects
    ADD CONSTRAINT directus_deployment_projects_pkey PRIMARY KEY (id);


--
-- Name: directus_deployment_runs directus_deployment_runs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_deployment_runs
    ADD CONSTRAINT directus_deployment_runs_pkey PRIMARY KEY (id);


--
-- Name: directus_deployments directus_deployments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_deployments
    ADD CONSTRAINT directus_deployments_pkey PRIMARY KEY (id);


--
-- Name: directus_deployments directus_deployments_provider_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_deployments
    ADD CONSTRAINT directus_deployments_provider_unique UNIQUE (provider);


--
-- Name: directus_extensions directus_extensions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_extensions
    ADD CONSTRAINT directus_extensions_pkey PRIMARY KEY (id);


--
-- Name: directus_fields directus_fields_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_fields
    ADD CONSTRAINT directus_fields_pkey PRIMARY KEY (id);


--
-- Name: directus_files directus_files_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_files
    ADD CONSTRAINT directus_files_pkey PRIMARY KEY (id);


--
-- Name: directus_flows directus_flows_operation_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_flows
    ADD CONSTRAINT directus_flows_operation_unique UNIQUE (operation);


--
-- Name: directus_flows directus_flows_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_flows
    ADD CONSTRAINT directus_flows_pkey PRIMARY KEY (id);


--
-- Name: directus_folders directus_folders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_folders
    ADD CONSTRAINT directus_folders_pkey PRIMARY KEY (id);


--
-- Name: directus_migrations directus_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_migrations
    ADD CONSTRAINT directus_migrations_pkey PRIMARY KEY (version);


--
-- Name: directus_notifications directus_notifications_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_notifications
    ADD CONSTRAINT directus_notifications_pkey PRIMARY KEY (id);


--
-- Name: directus_oauth_clients directus_oauth_clients_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_oauth_clients
    ADD CONSTRAINT directus_oauth_clients_pkey PRIMARY KEY (client_id);


--
-- Name: directus_oauth_codes directus_oauth_codes_code_hash_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_oauth_codes
    ADD CONSTRAINT directus_oauth_codes_code_hash_unique UNIQUE (code_hash);


--
-- Name: directus_oauth_codes directus_oauth_codes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_oauth_codes
    ADD CONSTRAINT directus_oauth_codes_pkey PRIMARY KEY (id);


--
-- Name: directus_oauth_consents directus_oauth_consents_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_oauth_consents
    ADD CONSTRAINT directus_oauth_consents_pkey PRIMARY KEY (id);


--
-- Name: directus_oauth_consents directus_oauth_consents_user_client_redirect_uri_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_oauth_consents
    ADD CONSTRAINT directus_oauth_consents_user_client_redirect_uri_unique UNIQUE ("user", client, redirect_uri);


--
-- Name: directus_oauth_tokens directus_oauth_tokens_client_user_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_oauth_tokens
    ADD CONSTRAINT directus_oauth_tokens_client_user_unique UNIQUE (client, "user");


--
-- Name: directus_oauth_tokens directus_oauth_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_oauth_tokens
    ADD CONSTRAINT directus_oauth_tokens_pkey PRIMARY KEY (id);


--
-- Name: directus_operations directus_operations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_operations
    ADD CONSTRAINT directus_operations_pkey PRIMARY KEY (id);


--
-- Name: directus_operations directus_operations_reject_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_operations
    ADD CONSTRAINT directus_operations_reject_unique UNIQUE (reject);


--
-- Name: directus_operations directus_operations_resolve_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_operations
    ADD CONSTRAINT directus_operations_resolve_unique UNIQUE (resolve);


--
-- Name: directus_panels directus_panels_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_panels
    ADD CONSTRAINT directus_panels_pkey PRIMARY KEY (id);


--
-- Name: directus_permissions directus_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_permissions
    ADD CONSTRAINT directus_permissions_pkey PRIMARY KEY (id);


--
-- Name: directus_policies directus_policies_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_policies
    ADD CONSTRAINT directus_policies_pkey PRIMARY KEY (id);


--
-- Name: directus_presets directus_presets_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_presets
    ADD CONSTRAINT directus_presets_pkey PRIMARY KEY (id);


--
-- Name: directus_relations directus_relations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_relations
    ADD CONSTRAINT directus_relations_pkey PRIMARY KEY (id);


--
-- Name: directus_revisions directus_revisions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_revisions
    ADD CONSTRAINT directus_revisions_pkey PRIMARY KEY (id);


--
-- Name: directus_roles directus_roles_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_roles
    ADD CONSTRAINT directus_roles_pkey PRIMARY KEY (id);


--
-- Name: directus_sessions directus_sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_sessions
    ADD CONSTRAINT directus_sessions_pkey PRIMARY KEY (token);


--
-- Name: directus_settings directus_settings_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_settings
    ADD CONSTRAINT directus_settings_pkey PRIMARY KEY (id);


--
-- Name: directus_shares directus_shares_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_shares
    ADD CONSTRAINT directus_shares_pkey PRIMARY KEY (id);


--
-- Name: directus_translations directus_translations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_translations
    ADD CONSTRAINT directus_translations_pkey PRIMARY KEY (id);


--
-- Name: directus_users directus_users_email_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_users
    ADD CONSTRAINT directus_users_email_unique UNIQUE (email);


--
-- Name: directus_users directus_users_external_identifier_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_users
    ADD CONSTRAINT directus_users_external_identifier_unique UNIQUE (external_identifier);


--
-- Name: directus_users directus_users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_users
    ADD CONSTRAINT directus_users_pkey PRIMARY KEY (id);


--
-- Name: directus_users directus_users_token_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_users
    ADD CONSTRAINT directus_users_token_unique UNIQUE (token);


--
-- Name: directus_versions directus_versions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_versions
    ADD CONSTRAINT directus_versions_pkey PRIMARY KEY (id);


--
-- Name: product_files product_files_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_files
    ADD CONSTRAINT product_files_pkey PRIMARY KEY (id);


--
-- Name: product product_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product
    ADD CONSTRAINT product_pkey PRIMARY KEY (id);


--
-- Name: product_tag product_tag_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_tag
    ADD CONSTRAINT product_tag_pkey PRIMARY KEY (id);


--
-- Name: tag tag_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tag
    ADD CONSTRAINT tag_pkey PRIMARY KEY (id);


--
-- Name: directus_activity_timestamp_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX directus_activity_timestamp_index ON public.directus_activity USING btree ("timestamp");


--
-- Name: directus_oauth_clients_date_created_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX directus_oauth_clients_date_created_index ON public.directus_oauth_clients USING btree (date_created);


--
-- Name: directus_oauth_codes_expires_at_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX directus_oauth_codes_expires_at_index ON public.directus_oauth_codes USING btree (expires_at);


--
-- Name: directus_oauth_codes_used_at_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX directus_oauth_codes_used_at_index ON public.directus_oauth_codes USING btree (used_at);


--
-- Name: directus_oauth_consents_client_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX directus_oauth_consents_client_index ON public.directus_oauth_consents USING btree (client);


--
-- Name: directus_oauth_tokens_code_hash_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX directus_oauth_tokens_code_hash_index ON public.directus_oauth_tokens USING btree (code_hash);


--
-- Name: directus_oauth_tokens_expires_at_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX directus_oauth_tokens_expires_at_index ON public.directus_oauth_tokens USING btree (expires_at);


--
-- Name: directus_oauth_tokens_previous_session_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX directus_oauth_tokens_previous_session_index ON public.directus_oauth_tokens USING btree (previous_session);


--
-- Name: directus_oauth_tokens_session_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX directus_oauth_tokens_session_index ON public.directus_oauth_tokens USING btree (session);


--
-- Name: directus_revisions_activity_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX directus_revisions_activity_index ON public.directus_revisions USING btree (activity);


--
-- Name: directus_revisions_parent_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX directus_revisions_parent_index ON public.directus_revisions USING btree (parent);


--
-- Name: directus_sessions_oauth_client_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX directus_sessions_oauth_client_index ON public.directus_sessions USING btree (oauth_client);


--
-- Name: directus_access directus_access_policy_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_access
    ADD CONSTRAINT directus_access_policy_foreign FOREIGN KEY (policy) REFERENCES public.directus_policies(id) ON DELETE CASCADE;


--
-- Name: directus_access directus_access_role_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_access
    ADD CONSTRAINT directus_access_role_foreign FOREIGN KEY (role) REFERENCES public.directus_roles(id) ON DELETE CASCADE;


--
-- Name: directus_access directus_access_user_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_access
    ADD CONSTRAINT directus_access_user_foreign FOREIGN KEY ("user") REFERENCES public.directus_users(id) ON DELETE CASCADE;


--
-- Name: directus_collections directus_collections_group_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_collections
    ADD CONSTRAINT directus_collections_group_foreign FOREIGN KEY ("group") REFERENCES public.directus_collections(collection);


--
-- Name: directus_comments directus_comments_user_created_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_comments
    ADD CONSTRAINT directus_comments_user_created_foreign FOREIGN KEY (user_created) REFERENCES public.directus_users(id) ON DELETE SET NULL;


--
-- Name: directus_comments directus_comments_user_updated_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_comments
    ADD CONSTRAINT directus_comments_user_updated_foreign FOREIGN KEY (user_updated) REFERENCES public.directus_users(id);


--
-- Name: directus_dashboards directus_dashboards_user_created_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_dashboards
    ADD CONSTRAINT directus_dashboards_user_created_foreign FOREIGN KEY (user_created) REFERENCES public.directus_users(id) ON DELETE SET NULL;


--
-- Name: directus_deployment_projects directus_deployment_projects_deployment_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_deployment_projects
    ADD CONSTRAINT directus_deployment_projects_deployment_foreign FOREIGN KEY (deployment) REFERENCES public.directus_deployments(id) ON DELETE CASCADE;


--
-- Name: directus_deployment_projects directus_deployment_projects_user_created_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_deployment_projects
    ADD CONSTRAINT directus_deployment_projects_user_created_foreign FOREIGN KEY (user_created) REFERENCES public.directus_users(id) ON DELETE SET NULL;


--
-- Name: directus_deployment_runs directus_deployment_runs_project_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_deployment_runs
    ADD CONSTRAINT directus_deployment_runs_project_foreign FOREIGN KEY (project) REFERENCES public.directus_deployment_projects(id) ON DELETE CASCADE;


--
-- Name: directus_deployment_runs directus_deployment_runs_user_created_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_deployment_runs
    ADD CONSTRAINT directus_deployment_runs_user_created_foreign FOREIGN KEY (user_created) REFERENCES public.directus_users(id) ON DELETE SET NULL;


--
-- Name: directus_deployments directus_deployments_user_created_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_deployments
    ADD CONSTRAINT directus_deployments_user_created_foreign FOREIGN KEY (user_created) REFERENCES public.directus_users(id) ON DELETE SET NULL;


--
-- Name: directus_files directus_files_folder_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_files
    ADD CONSTRAINT directus_files_folder_foreign FOREIGN KEY (folder) REFERENCES public.directus_folders(id) ON DELETE SET NULL;


--
-- Name: directus_files directus_files_modified_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_files
    ADD CONSTRAINT directus_files_modified_by_foreign FOREIGN KEY (modified_by) REFERENCES public.directus_users(id);


--
-- Name: directus_files directus_files_uploaded_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_files
    ADD CONSTRAINT directus_files_uploaded_by_foreign FOREIGN KEY (uploaded_by) REFERENCES public.directus_users(id);


--
-- Name: directus_flows directus_flows_user_created_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_flows
    ADD CONSTRAINT directus_flows_user_created_foreign FOREIGN KEY (user_created) REFERENCES public.directus_users(id) ON DELETE SET NULL;


--
-- Name: directus_folders directus_folders_parent_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_folders
    ADD CONSTRAINT directus_folders_parent_foreign FOREIGN KEY (parent) REFERENCES public.directus_folders(id);


--
-- Name: directus_notifications directus_notifications_recipient_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_notifications
    ADD CONSTRAINT directus_notifications_recipient_foreign FOREIGN KEY (recipient) REFERENCES public.directus_users(id) ON DELETE CASCADE;


--
-- Name: directus_notifications directus_notifications_sender_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_notifications
    ADD CONSTRAINT directus_notifications_sender_foreign FOREIGN KEY (sender) REFERENCES public.directus_users(id);


--
-- Name: directus_oauth_codes directus_oauth_codes_client_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_oauth_codes
    ADD CONSTRAINT directus_oauth_codes_client_foreign FOREIGN KEY (client) REFERENCES public.directus_oauth_clients(client_id) ON DELETE CASCADE;


--
-- Name: directus_oauth_codes directus_oauth_codes_user_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_oauth_codes
    ADD CONSTRAINT directus_oauth_codes_user_foreign FOREIGN KEY ("user") REFERENCES public.directus_users(id) ON DELETE CASCADE;


--
-- Name: directus_oauth_consents directus_oauth_consents_client_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_oauth_consents
    ADD CONSTRAINT directus_oauth_consents_client_foreign FOREIGN KEY (client) REFERENCES public.directus_oauth_clients(client_id) ON DELETE CASCADE;


--
-- Name: directus_oauth_consents directus_oauth_consents_user_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_oauth_consents
    ADD CONSTRAINT directus_oauth_consents_user_foreign FOREIGN KEY ("user") REFERENCES public.directus_users(id) ON DELETE CASCADE;


--
-- Name: directus_oauth_tokens directus_oauth_tokens_client_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_oauth_tokens
    ADD CONSTRAINT directus_oauth_tokens_client_foreign FOREIGN KEY (client) REFERENCES public.directus_oauth_clients(client_id) ON DELETE CASCADE;


--
-- Name: directus_oauth_tokens directus_oauth_tokens_user_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_oauth_tokens
    ADD CONSTRAINT directus_oauth_tokens_user_foreign FOREIGN KEY ("user") REFERENCES public.directus_users(id) ON DELETE CASCADE;


--
-- Name: directus_operations directus_operations_flow_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_operations
    ADD CONSTRAINT directus_operations_flow_foreign FOREIGN KEY (flow) REFERENCES public.directus_flows(id) ON DELETE CASCADE;


--
-- Name: directus_operations directus_operations_reject_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_operations
    ADD CONSTRAINT directus_operations_reject_foreign FOREIGN KEY (reject) REFERENCES public.directus_operations(id);


--
-- Name: directus_operations directus_operations_resolve_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_operations
    ADD CONSTRAINT directus_operations_resolve_foreign FOREIGN KEY (resolve) REFERENCES public.directus_operations(id);


--
-- Name: directus_operations directus_operations_user_created_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_operations
    ADD CONSTRAINT directus_operations_user_created_foreign FOREIGN KEY (user_created) REFERENCES public.directus_users(id) ON DELETE SET NULL;


--
-- Name: directus_panels directus_panels_dashboard_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_panels
    ADD CONSTRAINT directus_panels_dashboard_foreign FOREIGN KEY (dashboard) REFERENCES public.directus_dashboards(id) ON DELETE CASCADE;


--
-- Name: directus_panels directus_panels_user_created_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_panels
    ADD CONSTRAINT directus_panels_user_created_foreign FOREIGN KEY (user_created) REFERENCES public.directus_users(id) ON DELETE SET NULL;


--
-- Name: directus_permissions directus_permissions_policy_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_permissions
    ADD CONSTRAINT directus_permissions_policy_foreign FOREIGN KEY (policy) REFERENCES public.directus_policies(id) ON DELETE CASCADE;


--
-- Name: directus_presets directus_presets_role_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_presets
    ADD CONSTRAINT directus_presets_role_foreign FOREIGN KEY (role) REFERENCES public.directus_roles(id) ON DELETE CASCADE;


--
-- Name: directus_presets directus_presets_user_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_presets
    ADD CONSTRAINT directus_presets_user_foreign FOREIGN KEY ("user") REFERENCES public.directus_users(id) ON DELETE CASCADE;


--
-- Name: directus_revisions directus_revisions_activity_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_revisions
    ADD CONSTRAINT directus_revisions_activity_foreign FOREIGN KEY (activity) REFERENCES public.directus_activity(id) ON DELETE CASCADE;


--
-- Name: directus_revisions directus_revisions_parent_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_revisions
    ADD CONSTRAINT directus_revisions_parent_foreign FOREIGN KEY (parent) REFERENCES public.directus_revisions(id);


--
-- Name: directus_revisions directus_revisions_version_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_revisions
    ADD CONSTRAINT directus_revisions_version_foreign FOREIGN KEY (version) REFERENCES public.directus_versions(id) ON DELETE CASCADE;


--
-- Name: directus_roles directus_roles_parent_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_roles
    ADD CONSTRAINT directus_roles_parent_foreign FOREIGN KEY (parent) REFERENCES public.directus_roles(id);


--
-- Name: directus_sessions directus_sessions_oauth_client_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_sessions
    ADD CONSTRAINT directus_sessions_oauth_client_foreign FOREIGN KEY (oauth_client) REFERENCES public.directus_oauth_clients(client_id) ON DELETE CASCADE;


--
-- Name: directus_sessions directus_sessions_share_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_sessions
    ADD CONSTRAINT directus_sessions_share_foreign FOREIGN KEY (share) REFERENCES public.directus_shares(id) ON DELETE CASCADE;


--
-- Name: directus_sessions directus_sessions_user_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_sessions
    ADD CONSTRAINT directus_sessions_user_foreign FOREIGN KEY ("user") REFERENCES public.directus_users(id) ON DELETE CASCADE;


--
-- Name: directus_settings directus_settings_project_logo_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_settings
    ADD CONSTRAINT directus_settings_project_logo_foreign FOREIGN KEY (project_logo) REFERENCES public.directus_files(id);


--
-- Name: directus_settings directus_settings_public_background_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_settings
    ADD CONSTRAINT directus_settings_public_background_foreign FOREIGN KEY (public_background) REFERENCES public.directus_files(id);


--
-- Name: directus_settings directus_settings_public_favicon_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_settings
    ADD CONSTRAINT directus_settings_public_favicon_foreign FOREIGN KEY (public_favicon) REFERENCES public.directus_files(id);


--
-- Name: directus_settings directus_settings_public_foreground_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_settings
    ADD CONSTRAINT directus_settings_public_foreground_foreign FOREIGN KEY (public_foreground) REFERENCES public.directus_files(id);


--
-- Name: directus_settings directus_settings_public_registration_role_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_settings
    ADD CONSTRAINT directus_settings_public_registration_role_foreign FOREIGN KEY (public_registration_role) REFERENCES public.directus_roles(id) ON DELETE SET NULL;


--
-- Name: directus_settings directus_settings_storage_default_folder_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_settings
    ADD CONSTRAINT directus_settings_storage_default_folder_foreign FOREIGN KEY (storage_default_folder) REFERENCES public.directus_folders(id) ON DELETE SET NULL;


--
-- Name: directus_shares directus_shares_collection_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_shares
    ADD CONSTRAINT directus_shares_collection_foreign FOREIGN KEY (collection) REFERENCES public.directus_collections(collection) ON DELETE CASCADE;


--
-- Name: directus_shares directus_shares_role_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_shares
    ADD CONSTRAINT directus_shares_role_foreign FOREIGN KEY (role) REFERENCES public.directus_roles(id) ON DELETE CASCADE;


--
-- Name: directus_shares directus_shares_user_created_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_shares
    ADD CONSTRAINT directus_shares_user_created_foreign FOREIGN KEY (user_created) REFERENCES public.directus_users(id) ON DELETE SET NULL;


--
-- Name: directus_users directus_users_role_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_users
    ADD CONSTRAINT directus_users_role_foreign FOREIGN KEY (role) REFERENCES public.directus_roles(id) ON DELETE SET NULL;


--
-- Name: directus_versions directus_versions_collection_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_versions
    ADD CONSTRAINT directus_versions_collection_foreign FOREIGN KEY (collection) REFERENCES public.directus_collections(collection) ON DELETE CASCADE;


--
-- Name: directus_versions directus_versions_user_created_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_versions
    ADD CONSTRAINT directus_versions_user_created_foreign FOREIGN KEY (user_created) REFERENCES public.directus_users(id) ON DELETE SET NULL;


--
-- Name: directus_versions directus_versions_user_updated_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directus_versions
    ADD CONSTRAINT directus_versions_user_updated_foreign FOREIGN KEY (user_updated) REFERENCES public.directus_users(id);


--
-- Name: product product_city_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product
    ADD CONSTRAINT product_city_foreign FOREIGN KEY (city) REFERENCES public.city(id) ON DELETE SET NULL;


--
-- Name: product_files product_files_directus_files_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_files
    ADD CONSTRAINT product_files_directus_files_id_foreign FOREIGN KEY (directus_files_id) REFERENCES public.directus_files(id) ON DELETE SET NULL;


--
-- Name: product_files product_files_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_files
    ADD CONSTRAINT product_files_product_id_foreign FOREIGN KEY (product_id) REFERENCES public.product(id) ON DELETE SET NULL;


--
-- Name: product_tag product_tag_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_tag
    ADD CONSTRAINT product_tag_product_id_foreign FOREIGN KEY (product_id) REFERENCES public.product(id) ON DELETE SET NULL;


--
-- Name: product_tag product_tag_tag_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_tag
    ADD CONSTRAINT product_tag_tag_id_foreign FOREIGN KEY (tag_id) REFERENCES public.tag(id) ON DELETE SET NULL;


--
-- Name: product product_thumbnail_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product
    ADD CONSTRAINT product_thumbnail_foreign FOREIGN KEY (thumbnail) REFERENCES public.directus_files(id) ON DELETE SET NULL;


--
-- Name: product product_user_created_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product
    ADD CONSTRAINT product_user_created_foreign FOREIGN KEY (user_created) REFERENCES public.directus_users(id);


--
-- PostgreSQL database dump complete
--

\unrestrict WZSdvXmh9CHdcZfFU5DNHLpMO4hTVJTOogkbDaL2T5KlcHdIQtOeDxxymyMGeM3

